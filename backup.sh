#!/bin/bash
# backup.sh - Copies .txt files from ../Linux into a timestamped backup folder
src="../Linux"
dest="/tmp/backup_$(date +%Y%m%d_%H%M%S)"

if [ ! -d "$src" ]; then
  echo "Source folder not found: $src"
  exit 1
fi

mkdir -p "$dest"
count=0
for f in "$src"/*.txt; do
  cp "$f" "$dest"
  count=$((count+1))
done
echo "Backed up $count files to $dest"
