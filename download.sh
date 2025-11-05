#!/bin/bash

echo 'ipxe downloader' && sleep 1
echo 'start downloading for every menu entrypoint:' && sleep 1

### ipxe files
echo '- downloading ipxe files'
wget -N -P tftp --quiet --show-progress --input-file=tftp/download.wget
echo ''

### alpine
echo '- downloading alpine files'
wget -N -P images/alpine322 --quiet --show-progress --input-file=images/alpine322/download.wget
echo ''

### debian
echo '- downloading debian files'
wget -N -P images/debian13 --quiet --show-progress --input-file=images/debian13/download.wget
echo ''

### memtest86+
echo '- downloading memtest86+ files'
wget -N -P images/memtest86 --quiet --show-progress --input-file=images/memtest86/download.wget
unzip -q -o -d images/memtest86 images/memtest86/mt86plus_7.20.binaries.zip memtest64.bin
unzip -q -o -d images/memtest86 images/memtest86/mt86plus_7.20.binaries.zip memtest64.efi
rm images/memtest86/mt86plus_7.20.binaries.zip
echo ''

### ntpasswd
echo '- downloading ntpasswd files'
wget -N -P images/ntpasswd --quiet --show-progress --input-file=images/ntpasswd/download.wget
unzip -q -o -d images/ntpasswd images/ntpasswd/usb140201.zip vmlinuz
unzip -q -o -d images/ntpasswd images/ntpasswd/usb140201.zip initrd.cgz
unzip -q -o -d images/ntpasswd images/ntpasswd/usb140201.zip scsi.cgz
rm images/ntpasswd/usb140201.zip
echo ''

### ubuntu
#echo '- downloading ubuntu files'
#wget -P images/ubuntu2404 --quiet --show-progress --input-file=images/ubuntu2404/download.wget
#wget -P images/ubuntu2510 --quiet --show-progress --input-file=images/ubuntu2504/download.wget
