cd ~/install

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
EOF
