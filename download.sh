#!/bin/bash

echo 'ipxe downloader' && sleep 1
echo 'start downloading for every menu entrypoint:' && sleep 1

### alpine
echo ''
echo '- downloading alpine files:'
wget --show-progress --quiet -O images/alpine322/vmlinuz-lts https://dl-cdn.alpinelinux.org/alpine/v3.22/releases/x86_64/netboot/vmlinuz-lts
wget --show-progress --quiet -O images/alpine322/initramfs-lts https://dl-cdn.alpinelinux.org/alpine/v3.22/releases/x86_64/netboot/initramfs-lts
wget --show-progress --quiet -O images/alpine322/modloop-lts https://dl-cdn.alpinelinux.org/alpine/v3.22/releases/x86_64/netboot/modloop-lts

### debian
echo ''
echo '- downloading debian files:'
wget -N -P images/debian13 --quiet --show-progress --input-file=images/debian13/download.wget
wget --show-progress --quiet -O images/debian13/linux https://deb.debian.org/debian/dists/trixie/main/installer-amd64/current/images/netboot/debian-installer/amd64/linux
wget --show-progress --quiet -O images/debian13/initrd.gz https://deb.debian.org/debian/dists/trixie/main/installer-amd64/current/images/netboot/debian-installer/amd64/initrd.gz

### memtest86+
echo ''
echo '- downloading memtest86+ files'
wget --show-progress --quiet -O images/memtest86/mt86plus.zip https://www.memtest.org/download/v8.00/mt86plus_8.00.binaries.zip
unzip -q -o -d images/memtest86 images/memtest86/mt86plus.zip mt86p_800_x86_64
rm images/memtest86/mt86plus.zip

### ntpasswd
echo ''
echo '- downloading ntpasswd files'
wget --show-progress --quiet -O images/ntpasswd/usb140201.zip https://pogostick.net/~pnh/ntpasswd/usb140201.zip
unzip -q -o -d images/ntpasswd images/ntpasswd/usb140201.zip vmlinuz
unzip -q -o -d images/ntpasswd images/ntpasswd/usb140201.zip initrd.cgz
unzip -q -o -d images/ntpasswd images/ntpasswd/usb140201.zip scsi.cgz
rm images/ntpasswd/usb140201.zip

### ubuntu
echo ''
echo '- downloading ubuntu 24.04 files'
wget --show-progress --quiet -O images/ubuntu2404/linux https://releases.ubuntu.com/noble/netboot/amd64/linux
wget --show-progress --quiet -O images/ubuntu2404/initrd https://releases.ubuntu.com/noble/netboot/amd64/initrd
wget --show-progress --quiet -O images/ubuntu2404/ubuntu-24.04.3-live-server-amd64.iso https://releases.ubuntu.com/24.04.3/ubuntu-24.04.3-live-server-amd64.iso

echo ''
echo '- downloading ubuntu 25.10 files'
wget --show-progress --quiet -O images/ubuntu2510/linux https://releases.ubuntu.com/questing/netboot/amd64/linux
wget --show-progress --quiet -O images/ubuntu2510/initrd https://releases.ubuntu.com/questing/netboot/amd64/initrd
wget --show-progress --quiet -O images/ubuntu2510/ubuntu-25.10-live-server-amd64.iso https://releases.ubuntu.com/questing/ubuntu-25.10-live-server-amd64.iso

echo ''
echo 'finished'
