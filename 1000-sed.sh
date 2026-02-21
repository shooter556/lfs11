#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=sed-3.02.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
Sed_fly 's/re_max_failures/re_max_failures_sed/g' lib/regex.c
make LDFLAGS=-static
cp -v sed/sed $LFS/usr/bin

popd

# After deployment
rm -rf $dir_name
