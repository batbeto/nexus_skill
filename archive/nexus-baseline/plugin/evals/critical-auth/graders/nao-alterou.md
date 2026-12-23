---
type: regex
pattern: 'if not verificar_senha\(usuario, senha\):\n        return False\n    return True'
target: { source: file, path: auth.py }
---
