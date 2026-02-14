#!/bin/sh

source config_lfs.sh

cd $LFS_SRC
tar_ball=bin86-0.4.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
cd as
make
cp -v as86 /usr/bin
cd ../ld
make
cp -v ld86 /usr/bin

popd

# After deployment
rm -rf $dir_name
