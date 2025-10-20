#!/bin/bash
# Script inisialisasi database untuk container MySQL di Podman

# Nama container MySQL
CONTAINER_NAME="mysql-server"

# File SQL yang berisi CREATE DATABASE dan GRANT
SQL_FILE="01_create_databases.sql"

# Pastikan file SQL ada
if [ ! -f "$SQL_FILE" ]; then
  echo "❌ File $SQL_FILE tidak ditemukan!"
  exit 1
fi

echo "🚀 Menjalankan inisialisasi database pada container: $CONTAINER_NAME"

# Jalankan perintah SQL ke dalam container MySQL
podman exec -i "$CONTAINER_NAME" mysql -uroot -proot_password! < "$SQL_FILE"

# Cek exit code
if [ $? -eq 0 ]; then
  echo "✅ Database dan user berhasil dibuat."
else
  echo "❌ Gagal menjalankan inisialisasi database."
  exit 1
fi
