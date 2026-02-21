#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=grep-2.4.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --disable-nls
Sed_fly 's/re_max_failures/re_max_failures_sed/g' src/regex.c
make LDFLAGS=-static
for i in egrep fgrep grep
do
cp -v src/$i $LFS/usr/bin
done

popd

# After deployment
rm -rf $dir_name
