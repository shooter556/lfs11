#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=diffutils-2.7.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --disable-nls
Sed_fly 's/re_max_failures/re_max_failures_sed/g' regex.c
make LDFLAGS=-static
for i in cmp diff diff3 sdiff
do
cp -v $i $LFS/bin
done

popd

# After deployment
rm -rf $dir_name
