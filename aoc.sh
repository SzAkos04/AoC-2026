#!/usr/bin/env bash
# usage: ./aoc.sh [day] [year] => downloads NN/input.txt (default: today)
# cookie: $AOC_SESSION or the first line of ~/.aoc_session
set -euo pipefail
cd "$(dirname "$0")"

d=$((10#${1:-$(date +%d)}))
year=${2:-$(date +%Y)}
dir=$(printf %02d "$d")
session=${AOC_SESSION:-$(head -n1 ~/.aoc_session)}

mkdir -p "$dir"
[ -s "$dir/input.txt" ] && { echo "$dir/input.txt already exists"; exit 0; }

curl -fsS -A "github.com/SzAkos04/aoc (personal download script)" \
  -H "Cookie: session=$session" \
  "https://adventofcode.com/$year/day/$d/input" -o "$dir/input.txt"
echo "saved $dir/input.txt"
