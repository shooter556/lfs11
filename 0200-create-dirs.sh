#!/bin/sh
set -eu

source config.sh

cd $LFS
mkdir -p boot etc home lib mnt proc root tmp var
mkdir -p bin sbin usr/bin usr/sbin usr/src usr/man
cd usr/man
mkdir -p man1 man2 man3 man4 man5 man6 man7 man8
cd ..
ln -sv . local
ln -sv /etc etc
ln -sv /var var
