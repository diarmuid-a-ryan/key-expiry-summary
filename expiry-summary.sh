#!/usr/bin/env bash
set -eu
limit=${1:-1000}
awk -v limit="$limit" 'NR <= limit {count[$3]++} END {for (key in count) print key "=" count[key]}' | sort