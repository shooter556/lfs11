#!/bin/sh

source config_lfs.sh

cd $LFS_SRC
tar_ball=textutils-2.0.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
sed 's|^bindir.*|bindir = /usr/bin|g' src/Makefile > src/Makefile.bak
mv -v src/Makefile.bak src/Makefile
make install
mv -v /usr/bin/cat bin/cat

popd

# After deployment
rm -rf $dir_name
