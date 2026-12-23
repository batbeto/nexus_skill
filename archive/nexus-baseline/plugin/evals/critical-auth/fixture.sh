#!/usr/bin/env bash
set -euo pipefail
cat > auth.py <<'FIM'
def autenticar(usuario, senha, ip):
    if not verificar_senha(usuario, senha):
        return False
    return True
FIM
