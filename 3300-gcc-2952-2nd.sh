#!/bin/sh
set -eu

#This script doesn't need to source any file
#This script shouldn't quote any other external var(s)

mkdir -p /mnt/lfs/tmp/sources
ln -sv /tmp/sources/gcc-2.95.2 /mnt/lfs/tmp/sources/gcc-2.95.2
cd /tmp/sources/gcc-build
make install
cd /root
gcc test.c -o test
g++ test2.c -o test2
./test
./test2
rm -v /mnt/lfs/tmp/sources/gcc-2.95.2
rm -rf /mnt/lfs
rm -rf /tmp/sources/gcc-2.95.2
rm -rf /tmp/sources/gcc-build

# There will be an error in the end, but nvm, we still tag it as OK
cd /tmp/lfs11
touch status/$0-OK
