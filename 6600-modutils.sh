#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=modutils-2.3.8.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make CC=/usr/gcc2723/bin/gcc
make install

popd

# After deployment
rm -rf $dir_name
