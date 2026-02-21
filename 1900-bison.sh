#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=bison-1.28.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --disable-nls
make LDFLAGS=-static
cp -v src/bison $LFS/usr/bin
cp -v src/bison.simple $LFS/usr/share
cp -v src/bison.hairy $LFS/usr/share

popd

# After deployment
rm -rf $dir_name
