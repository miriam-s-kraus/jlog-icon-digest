#!/usr/bin/env sh
set -eu
export LC_ALL=C
printf 'unit,code,msg\n'
awk -F, '$2 >= 400 { print $1 "," $2 "," $3 }' | sort -t, -k1,1 -k2,2n
exit 0