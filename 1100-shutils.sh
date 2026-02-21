#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=sh-utils-2.0.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --disable-nls
make LDFLAGS=-static
for i in basename date echo expr false pwd sleep stty su tee true uname
do
cp -v src/$i $LFS/bin
done
cp -v src/chroot $LFS/sbin

popd

# After deployment
rm -rf $dir_name
