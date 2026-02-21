#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=findutils-4.1.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
Sed_fly '/basename/s/basename/basename2/' find/defs.h
Sed_fly '/basename/s/basename/basename2/' find/util.c
Sed_fly 's/re_max_failures/re_max_failures_sed/g' lib/regex.c
make LDFLAGS="-static" CFLAGS="-D_GNU_SOURCE"
cp -v find/find $LFS/usr/bin

popd

# After deployment
rm -rf $dir_name
