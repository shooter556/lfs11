#!/bin/sh

source config_lfs.sh

cd $LFS_SRC
tar_ball=fileutils-4.0.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
sed 's|^bindir.*|bindir = /bin|g; s|^sbindir.*|sbindir = /sbin|g; s|^sysconfdir.*|sysconfdir = /etc|g; s|^localstatedir.*|localstatedir = /var|g' Makefile > Makefile.tmp
mv Makefile.tmp Makefile
make install

popd

# After deployment
rm -rf $dir_name
mv /usr/bin/install /bin
