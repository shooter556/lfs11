#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=util-linux-2.9i.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

make LDFLAGS=-static
for i in losetup mount swapon umount
do
cp -v mount/$i $LFS/sbin
done
cd ..
rm -rf util-linux-2.9i
cd $LFS/sbin
ln -svf swapon swapoff

popd

# After deployment
rm -rf $dir_name
