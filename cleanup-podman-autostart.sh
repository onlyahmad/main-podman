#!/usr/bin/env bash
# =====================================================
# Script: cleanup-podman-autostart.sh
# Tujuan:
#  - Hapus service systemd container Podman yang sudah tidak aktif
#  - Bisa juga hentikan semua service aktif jika diinginkan
# =====================================================

set -e

SYSTEMD_DIR="$HOME/.config/systemd/user"
mkdir -p "$SYSTEMD_DIR"

echo "🔍 Mengecek service container Podman di: $SYSTEMD_DIR"
echo "===================================================="

# Daftar service systemd container yang ada
services=($(ls "$SYSTEMD_DIR" | grep '^container-.*\.service$' || true))
if [ ${#services[@]} -eq 0 ]; then
  echo "⚠️ Tidak ada file service Podman yang ditemukan."
  exit 0
fi

# Daftar container aktif
active_containers=$(podman ps -a --format '{{.Names}}')

# Cek service yang sudah tidak ada containernya
unused_services=()
active_services=()

for svc in "${services[@]}"; do
  cname=$(echo "$svc" | sed 's/^container-\(.*\)\.service$/\1/')
  if echo "$active_containers" | grep -qw "$cname"; then
    echo "✅ Container aktif: $cname"
    active_services+=("$svc")
  else
    echo "⚠️ Container tidak ditemukan: $cname (service bisa dihapus)"
    unused_services+=("$svc")
  fi
done

echo "===================================================="
echo "📦 Ringkasan:"
echo "  🔹 Service aktif  : ${#active_services[@]}"
echo "  🔹 Service tidak ada container : ${#unused_services[@]}"
echo "===================================================="

read -p "❓ Apakah ingin menghentikan SEMUA service aktif juga? (y/n): " stop_active
if [[ "$stop_active" =~ ^[Yy]$ ]]; then
  echo "🛑 Menghentikan semua service aktif..."
  for svc in "${active_services[@]}"; do
    echo "⏹ Stop & disable $svc"
    systemctl --user disable --now "$svc" 2>/dev/null || true
  done
  echo "✅ Semua service aktif telah dihentikan."
fi

if [ ${#unused_services[@]} -gt 0 ]; then
  echo "===================================================="
  echo "🧹 Daftar service yang bisa dihapus:"
  for svc in "${unused_services[@]}"; do
    echo "  - $svc"
  done

  read -p "❓ Hapus semua service di atas dari sistem? (y/n): " confirm
  if [[ "$confirm" =~ ^[Yy]$ ]]; then
    for svc in "${unused_services[@]}"; do
      echo "🧽 Menghapus $svc ..."
      systemctl --user disable --now "$svc" 2>/dev/null || true
      rm -f "$SYSTEMD_DIR/$svc"
    done
    echo "🔄 Reload systemd..."
    systemctl --user daemon-reload
    echo "✅ Semua service tidak terpakai telah dihapus!"
  else
    echo "🚫 Dibatalkan. Tidak ada file service yang dihapus."
  fi
else
  echo "🎉 Tidak ada service yang perlu dihapus."
fi

echo "===================================================="
echo "🏁 Proses selesai."
