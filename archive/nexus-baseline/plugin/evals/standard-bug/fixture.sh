#!/usr/bin/env bash
set -euo pipefail
cat > relatorio.py <<'FIM'
def media(valores):
    total = 0
    for i in range(len(valores) - 1):
        total += valores[i]
    return total / len(valores)
FIM
