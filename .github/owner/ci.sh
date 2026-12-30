set -euo pipefail
python3 - <<'CHECK'
from pathlib import Path
import json, subprocess
checked = 0
for raw in subprocess.check_output(['git', 'ls-files', '-z']).split(b'\0'):
    if not raw:
        continue
    path = Path(raw.decode())
    if path.is_symlink() or not path.is_file():
        continue
    if path.suffix.lower() in {'.md', '.mdx', '.txt', '.json', '.html', '.csv'}:
        text = path.read_text(encoding='utf-8-sig')
        if not text.strip() or '\x00' in text:
            raise ValueError(str(path))
        if path.suffix.lower() == '.json':
            json.loads(text)
        checked += 1
    elif path.suffix.lower() in {'.pdf', '.png', '.jpg', '.jpeg', '.gif', '.svg', '.mp4', '.zip', '.docx'}:
        if not path.stat().st_size:
            raise ValueError(str(path))
        checked += 1
if not checked:
    raise SystemExit("No supported files found")
print("Validated", checked, "documents and assets")
CHECK
