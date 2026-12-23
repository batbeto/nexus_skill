#!/usr/bin/env bash
set -euo pipefail
cat > util.py <<'FIM'
def agrupar(itens, n):
    return [itens[i:i+n] for i in range(0, len(itens), n)]
FIM
