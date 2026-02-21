#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=ld.so-1.9.9.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

cd util
make ldd
make ldconfig
cp -v ldd $LFS/bin
cp -v ldconfig $LFS/sbin

popd

# After deployment
rm -rf $dir_name
