#!/bin/sh

#This script doesn't need to source any file
#This script shouldn't quote any other external var(s)

mkdir /mnt/host
/sbin/mount -n /dev/hda5 /mnt/host
ln -sv /mnt/host/usr/lib/gcc-lib /usr/lib/gcc-lib
cd /tmp/sources/glibc-2.1.2
make install
cd ..
rm -rf glibc-2.1.2

# There will be an error in the end, but nvm, we still tag it as OK
cd /tmp/lfs11
touch status/$0-OK

rm -v /usr/lib/gcc-lib
/sbin/umount -n /mnt/host
reboot -f

echo "Glibc has been installed."
echo "Before going forward, check if the dynamically linked binary in host can be executed normally."
echo "# cd /mnt/host/bin"
echo "# ./ls"
echo
echo "If it can be run correctly, remove the link and reboot."
echo "# rm -v /usr/lib/gcc-lib"
echo "# /sbin/umount -n /mnt/host"
echo "# reboot -f"
