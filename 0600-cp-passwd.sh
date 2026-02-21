#!/bin/sh
set -eu

source config.sh

head -1 /etc/passwd > $LFS/etc/passwd
head -1 /etc/group > $LFS/etc/group
