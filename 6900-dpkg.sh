#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=dpkg_1.4.0.35.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
cd scripts
make start-stop-daemon
cp start-stop-daemon /sbin
cp start-stop-daemon.8 /usr/man/man8

popd

# After deployment
rm -rf $dir_name
