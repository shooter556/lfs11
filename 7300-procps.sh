#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=procps-2.0.6.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

make CC=/usr/gcc2723/bin/gcc
Sed_fly '/^XSCPT/s/$/#/' Makefile
mkdir -p /usr/X11R6/bin
make install

popd

# After deployment
rm -rf $dir_name
