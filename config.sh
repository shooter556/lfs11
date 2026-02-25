#!/bin/sh
set -eu

SWAP_PAR="/dev/hdb1"
ROOT_PAR="/dev/hdb2"
HOST_ROOT_PAR="/dev/hda5"
LFS="/mnt/lfs"
LFS_SRC="$LFS/tmp/sources"
FTP_TARGET="192.168.50.102"
SOURCE_DIR="/pub/lfs/lfs10_packages_suse"
CODE_SOURCE_DIR="/pub/github/lfs11"
CODE_TARGET_DIR="$LFS/tmp/lfs11"
LFTP_APP="/usr/local/bin/lftp"
DEBUG=0
DISPLAY=0

source function.sh
