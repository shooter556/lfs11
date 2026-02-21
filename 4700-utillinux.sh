#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=util-linux-2.9i.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

cd lib
make
cd ../fdisk
make fdisk
make cfdisk
cp -v cfdisk /sbin
cp -v fdisk /sbin
cp -v cfdisk.8 /usr/man/man8
cp -v fdisk.8 /usr/man/man8
cd ../login-utils
cp -v login.1 /usr/man/man1
cp -v agetty.8 /usr/man/man8
cd ../mount
make
cp -v mount /sbin
cp -v umount /sbin
cp -v swapon /sbin
cp -v losetup /sbin
cp -v *.8 /usr/man/man8
rm -vf /sbin/swapoff
ln -svf /sbin/swapon /sbin/swapoff
cd ../sys-utils
make dmseg
make rdev
cp -v dmesg /bin
cp -v rdev /sbin
cp -v dmesg.8 /usr/man/man8
cp -v rdev.8 /usr/man/man8
cp -v swapdev.8 /usr/man/man8
cp -v ramsize.8 /usr/man/man8
cp -v vidmode.8 /usr/man/man8
cp -v rootflags.8 /usr/man/man8
ln -svf /sbin/rdev /sbin/swapdev
ln -svf /sbin/rdev /sbin/ramsize
ln -svf /sbin/rdev /sbin/vidmode
ln -svf /sbin/rdev /sbin/rootflags
cd ../text-utils
make more MOREHELPDIR=/usr/share/more
cp more /usr/bin
cp more.1 /usr/man/man1
mkdir -p /usr/share/more
cp -v more.help /usr/share/more
cd ../disk-utils
make mkswap
cp -v mkswap /sbin
cp -v mkswap.8 /usr/man/man8

popd

# After deployment
rm -rf $dir_name
