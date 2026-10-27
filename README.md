# IPXE boot
This repository contains a structure that allows for quick deployment of ipxe downloads.

## about
This project allows you:
 * install:
   *  debian 13
   *  ubuntu 24.04 / 25.10
   *  alpine linux 3.22
 * rescue:
   * memtest 8.0
   * live resque system
 * nfs-root ubuntu boot
 * custom client boot


## install
 - clone repository /path/to/ipxeroot
 - setup `httpd service` and set ip.addr:80/ipxe must point to /path/to/ipxeroot
 - setup `tftp service` and set root to /path/to/ipxeroot/tftp
 - run `download.sh` to download all images/files needed
 - http/tftp/ipxeroot must me located at same host

## directory structure
```
├── boot.ipxe                # main ipxe file
├── config                   # dir for custom configuration
│   └── 192.168.100.110.ipxe # custom config for client 192.168.100.110
├── download.sh              # download script
├── examples                 # example configs isc-dhcp/dnsmasq/client
│   ├── 192.168.100.110.ipxe
│   ├── dhcpd.conf
│   └── dnsmasq.conf
├── images
│   ├── alpine322            # alpine 3.22 files
│   ├── debian13             # debian 13.1 files
│   ├── memtest86            # memtest 8.0 files
│   ├── ntpasswd             # ntpasswd 
│   ├── ubuntu2404           # ubuntu 24.04 lts
│   ├── ubuntu2404-nfs       # ubuntu 24.04 loading with nfs root
│   └── ubuntu2510           # ubuntu 25.10 latest
├── other                    # other files, example: nic card driver
├── README.md
└── tftp                     # tftp root, contains ipxe binaries
```
