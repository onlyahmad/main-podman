#!/usr/bin/env bash
# =====================================================
# Script: setup-podman-autostart-container.sh
# Tujuan: Autostart semua container Podman (tanpa tergantung infra/pod)
# =====================================================

set -e

echo "🔍 Mengecek Podman..."
if ! command -v podman &> /dev/null; then
  echo "❌ Podman belum terinstal. Silakan instal dulu sebelum menjalankan script ini."
  exit 1
fi

USER_NAME=$(whoami)
SYSTEMD_DIR="$HOME/.config/systemd/user"
mkdir -p "$SYSTEMD_DIR"

echo "🔧 Mengaktifkan systemd user linger untuk $USER_NAME ..."
loginctl enable-linger "$USER_NAME" || true

echo "📦 Mengambil daftar container Podman..."
CONTAINERS=$(podman ps -a --format "{{.Names}}")

if [ -z "$CONTAINERS" ]; then
  echo "⚠️ Tidak ada container yang ditemukan."
  exit 0
fi

echo "🛠 Membuat file systemd untuk container berikut:"
echo "$CONTAINERS"
echo "===================================================="

for c in $CONTAINERS; do
  echo "⚙️  Membuat systemd service untuk container: $c"
  podman generate systemd --name "$c" --files --new --restart-policy=always
  mv "container-$c.service" "$SYSTEMD_DIR/" || true
done

echo "🔄 Reload systemd user daemon..."
systemctl --user daemon-reload

echo "🚀 Mengaktifkan semua container systemd service..."
for c in $CONTAINERS; do
  systemctl --user enable --now "container-$c.service" || true
done

echo "===================================================="
echo "✅ Semua container telah diset agar otomatis start saat reboot!"
echo "💡 Cek status dengan:"
echo "   systemctl --user status container-<nama-container>.service"
echo "===================================================="
