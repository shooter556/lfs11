#!/bin/sh
set -eu

source config.sh

grep ^root /etc/passwd > $LFS/etc/passwd
grep ^root /etc/group > $LFS/etc/group
