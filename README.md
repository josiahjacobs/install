*Verification:* Run `ls -la ~/router-hack-toolkit` and confirm both `install.sh` (with `-rwxr-xr-x` executable permissions) and `README.md` are listed.

---

### 2. What This Script Installs (Grouped by Task)
* **Firmware & Flash Inspection (`binwalk`, `squashfs-tools`, `mtd-utils`):** Extracts, unpacks, and rebuilds router firmware `.bin` images and SquashFS/JFFS2 filesystems.
* **Hardware Console & Recovery (`minicom`, `screen`, `picocom`, `tftp-hpa`):** Connects to your router's internal UART/serial pins via a USB-to-TTL adapter and pushes recovery firmware over TFTP.
* **Network Discovery & Sniffing (`nmap`, `tcpdump`, `net-tools`, `sshpass`):** Finds your router's bootloader IP, open ports, and traffic patterns.
* **USB Drive & Partition Tools (`usbutils`, `exfatprogs`, `ntfs-3g`, `parted`):** Lets your laptop (and local server) read/write Windows (`NTFS`/`exFAT`), Mac, and Linux (`ext4`) USB drives without format errors.
* **Offline TV/Network Streaming (`minidlna`, `samba`, `ffmpeg`):** Turns your laptop or flashed router into an offline DLNA media server so smart TVs (including over MoCA coax adapters) can browse and play video files directly.

---

### 3. Push It to Your GitHub Account
Once you create a blank repository named `router-hack-toolkit` on GitHub, push your local folder up:

```bash
cd ~/router-hack-toolkit
git init
git add install.sh README.md
git commit -m "Add one-shot router hacking and USB/DLNA toolkit installer"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/router-hack-toolkit.git
git push -u origin main