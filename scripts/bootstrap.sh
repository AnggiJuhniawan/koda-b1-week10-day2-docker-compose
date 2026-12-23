#!/usr/bin/env bash

# Menghentikan script jika terjadi error
set -euo pipefail

# Memastikan Docker Engine dapat diakses
docker info > /dev/null

# Memeriksa apakah network sudah tersedia
if docker network inspect koda_data_network > /dev/null 2>&1; then

    # Tidak membuat ulang network yang sudah tersedia
    echo "koda_data_network already exists."

else

    # Membuat network jika belum tersedia
    docker network create koda_data_network

fi

# Menampilkan status proses
echo "Infrastructure bootstrap completed."
