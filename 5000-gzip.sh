#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=gzip-1.2.4a.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
Sed_fly 's|^bindir.*|bindir = /bin|g' src/Makefile
make install

popd

# After deployment
rm -rf $dir_name
