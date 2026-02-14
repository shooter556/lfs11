#!/bin/sh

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
boot=/dev/hda
map=/boot/map
install=/boot/boot.b
prompt
timeout=50
image=/boot/vmlinuz-2.2.5-15
    label=linux
    root=/dev/hda5
    read-only
image=/boot/lfskernel
    label=lfs
    root=/dev/hdb2
    read-only
EOF

mkdir -p /mnt/host
mount -n /dev/hda5 /mnt/host
cp -v /mnt/host/boot/lfskernel /boot
umount -n /mnt/host
rm -rf /mnt/host

