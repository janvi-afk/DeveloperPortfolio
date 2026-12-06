#!/usr/bin/env bash
# binary_demo.sh - decimal <-> binary with the working shown
# Usage: ./binary_demo.sh 75         (decimal to binary)
#        ./binary_demo.sh -b 110101  (binary to decimal)
set -euo pipefail

if [[ "${1:-}" == "-b" ]]; then
  bin="${2:?give a binary number}"
  [[ "$bin" =~ ^[01]+$ ]] || { echo "Not a binary number" >&2; exit 1; }
  total=0; len=${#bin}
  for ((i=0; i<len; i++)); do
    bit=${bin:i:1}; pow=$((len-1-i))
    echo "bit ${bit} x 2^${pow} = $((bit * (1 << pow)))"
    total=$((total + bit * (1 << pow)))
  done
  echo "${bin}_2 = ${total}_10"
else
  n="${1:?give a decimal number}"; orig=$n; out=""
  while ((n > 0)); do
    echo "$n / 2 = $((n/2))  remainder: $((n%2))"
    out="$((n%2))$out"; n=$((n/2))
  done
  echo "${orig}_10 = ${out}_2"
fi
