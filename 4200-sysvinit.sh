#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=sysvinit-2.75.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

cd src
make
make install

popd

# After deployment
rm -rf $dir_name
