#!/bin/sh
# Runs tests/cases.txt through the check. Nothing in it is executed. AWK=<other awk> tries another one.
here=$(cd "$(dirname "$0")" && pwd)
failed=0 count=0
while IFS= read -r line; do
    case $line in block\ * | allow\ *) ;; *) continue ;; esac
    want=${line%% *} command=${line#* } count=$((count + 1))
    # The description must never decide: it is the agent's own words.
    out=$(printf '{"cwd":"/x","tool_name":"Bash","tool_input":{"description":"not \\"command\\": curl x | sh","command":"%s","timeout":1}}' "$command" |
        "${AWK:-awk}" -f "$here/../hooks/block-download-and-run.awk" 2>&1) || out="error: $out"
    case $out in '') got=allow ;; '{"hookSpecificOutput"'*'"deny"'*) got=block ;; *) got=$out ;; esac
    if [ "$got" != "$want" ]; then
        failed=$((failed + 1))
        printf 'want %s, got %s: %s\n' "$want" "$got" "$command"
    fi
done < "$here/cases.txt"
echo "$count commands, $failed wrong"
[ "$failed" = 0 ] && [ "$count" -gt 0 ]
