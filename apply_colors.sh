#!/usr/bin/env bash
if [ ! -f colors.json ]; then
  echo "colors.json not found!"
  exit 1
fi
brand1=$(jq -r .brand1 colors.json)
brand2=$(jq -r .brand2 colors.json)
bg=$(jq -r .bg colors.json)
muted=$(jq -r .muted colors.json)

sed -i "s|--brand-1: #[0-9A-Fa-f]\{6\};|--brand-1: ${brand1};|" src/index.css || true
sed -i "s|--brand-2: #[0-9A-Fa-f]\{6\};|--brand-2: ${brand2};|" src/index.css || true
sed -i "s|--bg: #[0-9A-Fa-f]\{6\};|--bg: ${bg};|" src/index.css || true
sed -i "s|--muted: #[0-9A-Fa-f]\{6\};|--muted: ${muted};|" src/index.css || true

echo "Applied colors from colors.json to src/index.css (you may need to restart dev server)."
