#!/bin/bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

cat >/etc/apt/sources.list <<'EOF'
deb http://deb.debian.org/debian bookworm main contrib non-free non-free-firmware
deb http://deb.debian.org/debian bookworm-updates main contrib non-free non-free-firmware
deb http://security.debian.org/debian-security bookworm-security main contrib non-free non-free-firmware
EOF

apt-get update
apt-get install -y --no-install-recommends \
  systemd-sysv dbus sudo locales tzdata \
  xorg xserver-xorg-video-fbdev xserver-xorg-input-libinput \
  openbox obconf lightdm lightdm-gtk-greeter \
  pcmanfm lxterminal xterm \
  chromium \
  network-manager wireless-tools wpasupplicant \
  iproute2 iputils-ping dnsutils curl wget ca-certificates \
  usbutils pciutils lshw file less nano \
  procps psmisc udev kmod \
  fonts-dejavu fonts-liberation \
  policykit-1 dbus-x11

# A minimal non-root desktop account; password is set on first boot.
if ! id kumar >/dev/null 2>&1; then
  useradd -m -s /bin/bash -G sudo,audio,video,plugdev,netdev kumar
fi
passwd -l kumar || true

mkdir -p /etc/skel/.config/openbox
cat >/etc/skel/.config/openbox/autostart <<'EOF'
# Start a basic desktop panel if installed; keep the session compositor-free.
xsetroot -solid '#20242b' || true
EOF
mkdir -p /home/kumar/.config/openbox
cp /etc/skel/.config/openbox/autostart /home/kumar/.config/openbox/autostart
chown -R kumar:kumar /home/kumar

cat >/etc/lightdm/lightdm.conf.d/20-kumaros.conf <<'EOF'
[Seat:*]
greeter-session=lightdm-gtk-greeter
user-session=openbox
EOF
mkdir -p /usr/share/xsessions
cat >/usr/share/xsessions/openbox.desktop <<'EOF'
[Desktop Entry]
Name=KumarOS Openbox
Comment=Lightweight KumarOS desktop
Exec=openbox-session
Type=Application
EOF

systemctl enable NetworkManager.service
systemctl enable lightdm.service
systemctl enable kumaros-firstboot.service
systemctl enable kumaros-zram.service

apt-get clean
rm -rf /var/lib/apt/lists/*
