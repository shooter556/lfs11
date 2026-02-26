#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=$(ls $(Get_src_file $0)*)
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make LDFLAGS=-static
cp -v sed/sed $LFS/usr/bin

popd

# After deployment
rm -rf $dir_name
