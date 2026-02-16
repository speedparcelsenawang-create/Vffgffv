#!/bin/bash

# Script untuk memindahkan fail dari horizontol-img ke direktori utama

cd /workspaces/Vffgffv

# Salin semua fail dari horizontol-img ke direktori utama (exclude .git)
rsync -av --exclude='.git' horizontol-img/ .

# Buang direktori horizontol-img selepas fail dipindahkan
rm -rf horizontol-img

# Add semua fail ke git
git add .

# Commit perubahan
git commit -m "Move files from horizontol-img to root directory"

# Push ke main branch
git push origin main

echo "Fail berjaya dipindahkan dan push ke main!"
