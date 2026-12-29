#!/usr/bin/env bash
# Repeats the first error of a build log as an annotation, which can be read without signing in.
log="$1"
[ -f "$log" ] || exit 0
first=$(grep -nE '^ *error|panicked at' "$log" | head -1 | cut -d: -f1)
text=$(tail -n +"${first:-1}" "$log" | head -c 6000)
text=${text//'%'/'%25'}
text=${text//$'\r'/}
text=${text//$'\n'/'%0A'}
echo "::error title=Build log::$text"
