#!/bin/sh

source config_lfs.sh

cd $LFS_SRC
tar_ball=gzip-1.2.4a.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
sed 's|^bindir.*|bindir = /bin|g' src/Makefile > src/Makefile.bak
mv -v src/Makefile.bak src/Makefile
make install

popd

# After deployment
rm -rf $dir_name
