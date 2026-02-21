#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=gdbm-1.8.0.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
make BINOWN=root BINGRP=root install

popd

# After deployment
rm -rf $dir_name
