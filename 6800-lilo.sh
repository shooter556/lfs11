#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=lilo-21.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
make install

popd

# After deployment
rm -rf $dir_name

cat > /etc/lilo.conf << 'EOF'
boot=/dev/hdb
disk=/dev/hdb
    bios=0x80
root=/dev/hda2
install=/boot/boot.b
map=/boot/map
prompt
timeout=50
image=/boot/lfskernel
    label=lfs
    read-only
EOF

mkdir -p /mnt/host
mount -n /dev/hda1 /mnt/host
cp -v /mnt/host/lfskernel /boot
umount -n /mnt/host
rm -rf /mnt/host

