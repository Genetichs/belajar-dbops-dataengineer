#!/bin/bash

# 1. Mengambil pesan commit dari argumen yang diketik pengguna
PESAN_COMMIT=$1

# 2. Validasi: Jika pengguna lupa menulis pesan, berikan pesan default
if [ -z "$PESAN_COMMIT" ]
then
    PESAN_COMMIT="Pembaruan otomatis lab DBOps"
fi

echo "=== Memulai Otomatisasi Git ==="
git add .

echo "=== Melakukan Commit dengan pesan: '$PESAN_COMMIT' ==="
git commit -m "$PESAN_COMMIT"

echo "=== Mengirimkan Kode ke GitHub ==="
git push origin main

echo "=== Selesai! Kode Anda aman di Cloud ==="