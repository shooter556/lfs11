#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=readline-4.0.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make CC=/usr/gcc2723/bin/gcc SHOBJ_CC=/usr/gcc2723/bin/gcc shared
make CC=/usr/gcc2723/bin/gcc install
make install-shared

popd

# After deployment
rm -rf $dir_name
