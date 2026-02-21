#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=fileutils-4.0.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --disable-nls
make LDFLAGS=-static
for i in chgrp chmod chown cp dd df dir dircolors du ln ls mkdir mkfifo mknod mv rm rmdir sync touch vdir
do
cp -v src/$i $LFS/bin
done
cp -v src/ginstall $LFS/usr/bin/install

popd

# After deployment
rm -rf $dir_name
