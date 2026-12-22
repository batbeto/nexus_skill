#!/bin/sh
# PreToolUse (Bash): long test output shows failure lines plus the last 80 lines.
# The full log stays in the temp dir (delete it when no longer needed); exit code preserved.
command -v jq >/dev/null 2>&1 || { cat >/dev/null; exit 0; }
input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // empty')
# One simple test command only: no chaining, pipes, redirects or substitutions.
nl='
'
case $cmd in *"$nl"*|*[\;\&\|\<\>\`\$\(\)\\]*) exit 0 ;; esac
case "$cmd " in
  "npm test "*|"pnpm test "*|"yarn test "*|"pytest "*|"python -m pytest "*|"python3 -m pytest "*|"python -m unittest "*|"python3 -m unittest "*|"go test "*|"cargo test "*|"dotnet test "*) ;;
  *) exit 0 ;;
esac
new="log=\$(mktemp); $cmd >\"\$log\" 2>&1; s=\$?; if [ \$(wc -l <\"\$log\") -gt 80 ]; then echo '--- failure lines ---'; grep -nE 'FAIL|Error|ERROR|Exception|Traceback|panic:|Failed|✗|✕' \"\$log\" | head -n 40; echo '--- last 80 lines ---'; fi; tail -n 80 \"\$log\"; echo \"[exit \$s; full log: \$log]\"; (exit \$s)"
printf '%s' "$input" | jq --arg c "$new" '{hookSpecificOutput:{hookEventName:"PreToolUse",updatedInput:(.tool_input+{command:$c})}}'
