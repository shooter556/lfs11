#!/bin/sh

source config.sh

cd $LFS_SRC
tar_ball=m4-1.4.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
mv -v lib/regex.c lib/regex.c.bak
sed 's/re_max_failures/re_max_failures_sed/g' lib/regex.c.bak > lib/regex.c
make LDFLAGS=-static
cp -v src/m4 $LFS/usr/bin

popd

# After deployment
rm -rf $dir_name
