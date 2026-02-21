#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=bin86-0.4.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

make
cp -v ld/ld86 /usr/bin
cp -v as/as86 /usr/bin

popd

# After deployment
rm -rf $dir_name
