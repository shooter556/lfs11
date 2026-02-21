#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=tar-1.13.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --disable-nls
make LDFLAGS=-static
cp -v src/tar $LFS/bin

popd

# After deployment
rm -rf $dir_name
