#!/bin/sh

source config_lfs.sh

cd $LFS_SRC
tar_ball=bash-2.02.1.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --with-installed-readline
make CC=/usr/gcc2723/bin/gcc
sed 's|^bindir.*|bindir = /bin|g' Makefile > Makefile.tmp
mv Makefile.tmp Makefile
make install

popd

# After deployment
rm -rf $dir_name
