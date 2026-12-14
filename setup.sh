#!/usr/bin/env bash
# Pasang paket workflow Apk Builder ke repo GitHub kamu (jalankan dari folder paket ini).
# Pemakaian: bash setup.sh https://github.com/USERNAME/REPO.git
set -euo pipefail
REMOTE="${1:-}"
[ -n "$REMOTE" ] || { echo "Pemakaian: bash setup.sh https://github.com/USERNAME/REPO.git"; exit 1; }
command -v git > /dev/null || { echo "git belum terpasang (Termux: pkg install git)"; exit 1; }

git init -q -b main
git add -A
git -c user.name="Apk Builder" -c user.email="apkb@users.noreply.github.com" commit -q -m "Apk Builder: workflow"
git remote add origin "$REMOTE" 2> /dev/null || git remote set-url origin "$REMOTE"
git push -u origin main

# branch tempat Apk Builder menaruh data job (dibuat dari main)
git push origin main:refs/heads/apkb-jobs
echo
echo "Selesai. Buka Apk Builder, masuk sebagai owner, tab Owner, lalu tekan Verifikasi."
