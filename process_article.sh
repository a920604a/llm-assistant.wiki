#!/bin/bash
set -euo pipefail

# 檢查參數
if [[ -z "${1:-}" ]]; then
  echo "Missing ithome ironman day"
  exit 1
fi

scriptDir="$(dirname "$0")"
inputFile="${scriptDir}/${1}.md"
outputDir="${scriptDir}/outputs/day${1}"
outputFile="${outputDir}/${1}-article.md"

mkdir -p "$outputDir"

# Step 1. 移除 YAML front matter
python3 - <<'PYCODE' "$inputFile" "$outputFile"
import sys, frontmatter
in_file, out_file = sys.argv[1], sys.argv[2]
post = frontmatter.load(in_file)
with open(out_file, "w") as f:
    f.write(post.content)
PYCODE

# Step 2. 找 mermaid 區塊並轉圖片 (用 mermaid.ink API)
python3 - <<'PYCODE' "$outputFile"
import re, sys, base64, requests, urllib.parse

md_file = sys.argv[1]
with open(md_file, "r") as f:
    content = f.read()

def render_mermaid(code: str, idx: int) -> str:
    url = "https://mermaid.ink/img/" + urllib.parse.quote(code)
    out_file = f"{md_file}.mermaid{idx}.png"
    # 下載圖片
    r = requests.get(url)
    r.raise_for_status()
    with open(out_file, "wb") as f:
        f.write(r.content)
    return f"![Mermaid diagram](./{out_file.split('/')[-1]})"

pattern = re.compile(r"```mermaid\n(.*?)```", re.DOTALL)
new_content = pattern.sub(lambda m, c=[0]: render_mermaid(m.group(1), (c:= [c[0]+1])[0]), content)

with open(md_file, "w") as f:
    f.write(new_content)
PYCODE

# Step 3. 格式化 Markdown
mdformat "$outputFile"

echo "[INFO] Done. Output: $outputFile"
