#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=textutils-2.0.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --disable-nls
make LDFLAGS=-static
for i in cksum comm csplit cut expand fmt fold head join md5sum nl od paste pr sort split sum tac tail tr unexpand uniq wc
do
cp -v src/$i $LFS/usr/bin
done
cp -v src/cat $LFS/bin

popd

# After deployment
rm -rf $dir_name
