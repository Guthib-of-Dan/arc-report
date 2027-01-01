## Quick start

```bash
# toolchain (once):
sudo apt install texlive-full latexmk chktex 

# scripts runner (once):
curl -fsSL https://bun.sh/install | bash

# compile PDF, clean auxiliary files, verify amount of pages:
bun run export-pdf

# lint syntax + rules + spelling:
bun run lint
```
