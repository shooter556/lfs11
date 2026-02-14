#!/bin/sh

source config.sh

cd $LFS_SRC
tar_ball=gawk-3.0.4.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
mv -v regex.c regex.c.bak
sed 's/re_max_failures/re_max_failures_sed/g' regex.c.bak > regex.c
make CFLAGS="-O -static"
cp -v gawk $LFS/usr/bin
cd $LFS/usr/bin
ln -svf gawk awk

popd

# After deployment
rm -rf $dir_name
