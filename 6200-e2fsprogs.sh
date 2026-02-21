#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=e2fsprogs-1.18.tar.gz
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
