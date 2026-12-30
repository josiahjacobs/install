mkdir -p ~/router-hack-toolkit && cd ~/router-hack-toolkit

cat << 'EOF' > install.sh
#!/usr/bin/env bash
set -e

echo "=== Updating package lists ==="
sudo apt update

echo "=== Installing Firmware Extraction, Serial & Flashing Tools ==="
sudo apt install -y \
  git curl wget unzip p7zip-full \
  binwalk squashfs-tools mtd-utils \
  minicom screen picocom \
  tftp-hpa tftpd-hpa \
  nmap net-tools tcpdump wireshark-common \
  openssh-client sshpass

echo "=== Installing OpenWrt Image Builder & Build Dependencies ==="
sudo apt install -y \
  build-essential clang flex bison g++ gawk \
  gcc-multilib g++-multilib gettext git libncurses-dev \
  libssl-dev python3-distutils python3-setuptools \
  rsync swig unzip zlib1g-dev file wget

echo "=== Installing USB Storage, Filesystem & Media Streaming (DLNA/SMB) Tools ==="
sudo apt install -y \
  usbutils parted gdisk \
  exfatprogs ntfs-3g dosfstools e2fsprogs \
  minidlna samba smbclient cifs-utils \
  ffmpeg mpv

echo "=== Cloning OpenWrt Source & Firmware Mod Kit ==="
mkdir -p ~/router-tools && cd ~/router-tools
if [ ! -d "openwrt" ]; then
  git clone https://github.com/openwrt/openwrt.git
fi

echo "=== Setup Complete! ==="
echo "Tools installed: binwalk, squashfs-tools, mtd-utils, minicom, tftp-hpa, nmap, minidlna, samba, exfat/ntfs tools."
echo "OpenWrt repo cloned to: ~/router-tools/openwrt"
EOF

chmod +x install.sh

cat << 'EOF' > README.md
# Router Hack & Local Media Toolkit

One-shot installer for Ubuntu/Debian to inspect router firmware, communicate over UART/serial, flash via TFTP, read/mount multi-format USB drives, and stream local media over DLNA/SMB.

## Quick Install
```bash
git clone [https://github.com/YOUR_USERNAME/router-hack-toolkit.git](https://github.com/YOUR_USERNAME/router-hack-toolkit.git)
cd router-hack-toolkit
chmod +x install.sh
./install.sh
