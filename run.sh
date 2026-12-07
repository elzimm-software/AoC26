#!/usr/bin/env sh

set -euo

if [ "$#" -ne 2 ]; then
    echo "usage: ./build.sh <day> <test|real>"
    exit 1
fi

cabal run aoc_hs -- "$1" "inputs/day${1}/${2}.txt"
