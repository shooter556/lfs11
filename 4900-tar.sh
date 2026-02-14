#!/bin/sh

source config_lfs.sh

cd $LFS_SRC
tar_ball=tar-1.13.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
sed 's|^bindir.*|bindir = /bin|g; s|^libexecdir.*|libexecdir = /usr/bin|g' src/Makefile > src/Makefile.bak
mv -v src/Makefile.bak src/Makefile
make install

popd

# After deployment
rm -rf $dir_name
