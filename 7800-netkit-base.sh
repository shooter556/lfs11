#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=netkit-base-0.16.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
make install
cp -v etc.sample/services /etc
cp -v etc.sample/protocols /etc

popd

# After deployment
rm -rf $dir_name
