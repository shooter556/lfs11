#!/bin/sh

source config_lfs.sh

cd $LFS_SRC
tar_ball=util-linux-2.9i.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

cd login-utils
make agetty login
cp -v agetty $LFS/sbin
cp -v login $LFS/bin

popd

# After deployment
rm -rf $dir_name
mv /etc/inittab /etc/inittab.bak
sed '/1:2345:respawn:\/sbin\/sulogin/c\
1:2345:respawn:/sbin/agetty /dev/tty1 9600\
2:2345:respawn:/sbin/agetty /dev/tty2 9600\
3:2345:respawn:/sbin/agetty /dev/tty3 9600\
4:2345:respawn:/sbin/agetty /dev/tty4 9600\
5:2345:respawn:/sbin/agetty /dev/tty5 9600\
6:2345:respawn:/sbin/agetty /dev/tty6 9600' /etc/inittab.bak > /etc/inittab
rm -f /etc/inittab.bak
mkdir -p $LFS/var/run
touch $LFS/var/run/utmp
