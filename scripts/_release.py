#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""发版：建 GitHub Release 并上传 zip 资产。

由 release.sh 调用，通常不用直接跑。
用法：python _release.py <tag> <notes-file> <zip-path> <repo>
"""
import json
import os
import subprocess
import sys
import urllib.request
import urllib.error
import urllib.parse

try:
    sys.stdout.reconfigure(encoding="utf-8")
except Exception:
    pass

TAG = sys.argv[1]
NOTES_FILE = sys.argv[2]
ZIP = sys.argv[3]
REPO = sys.argv[4]

notes = open(NOTES_FILE, encoding="utf-8").read()

token = subprocess.run(
    ["git", "credential", "fill"],
    input="protocol=https\nhost=github.com\n\n",
    capture_output=True, text=True
).stdout
token = next((l.split("=", 1)[1] for l in token.splitlines()
              if l.startswith("password=")), "")
if not token:
    print("✗ 拿不到 GitHub 凭据，无法建 Release。")
    sys.exit(1)

# 代理：环境变量 → 仓库 git config http.proxy → 兜底 7890
proxy = os.environ.get("HTTPS_PROXY") or os.environ.get("https_proxy")
if not proxy:
    try:
        proxy = subprocess.run(
            ["git", "config", "--get", "http.proxy"],
            capture_output=True, text=True
        ).stdout.strip() or None
    except Exception:
        proxy = None
if not proxy:
    proxy = "http://127.0.0.1:7890"
opener = urllib.request.build_opener(
    urllib.request.ProxyHandler({"http": proxy, "https": proxy})
)

def call(url, data=None, content_type="application/json", method=None):
    req = urllib.request.Request(url, data=data, method=method or ("POST" if data else "GET"))
    req.add_header("Authorization", f"Bearer {token}")
    req.add_header("Accept", "application/vnd.github+json")
    if content_type:
        req.add_header("Content-Type", content_type)
    try:
        with opener.open(req, timeout=90) as r:
            return json.loads(r.read().decode("utf-8"))
    except urllib.error.HTTPError as e:
        if e.code == 404:
            return None
        print("✗ HTTP", e.code, e.read().decode("utf-8", "replace")[:500])
        sys.exit(1)

# 已存在同 tag 的 Release 就复用（不重复建）
existing = call(f"https://api.github.com/repos/{REPO}/releases/tags/{urllib.parse.quote(TAG)}")
if existing and existing.get("id"):
    rel = existing
    print(f"· Release {TAG} 已存在，复用：{rel['html_url']}")
else:
    payload = json.dumps({
        "tag_name": TAG,
        "name": TAG,
        "body": notes,
        "draft": False,
        "prerelease": False,
    }, ensure_ascii=False).encode("utf-8")
    rel = call(f"https://api.github.com/repos/{REPO}/releases", payload)
    print(f"✓ Release 已建：{rel['html_url']}")

upload_url = rel["upload_url"].split("{")[0]
name = os.path.basename(ZIP)

# 同名资产先删掉，避免重跑时 422
for a in rel.get("assets", []):
    if a.get("name") == name:
        call(f"https://api.github.com/repos/{REPO}/releases/assets/{a['id']}",
             data=b"", method="DELETE")
with open(ZIP, "rb") as f:
    blob = f.read()
call(f"{upload_url}?name={urllib.parse.quote(name)}", blob,
     content_type="application/zip")
print(f"✓ 资产已上传：{name}")
