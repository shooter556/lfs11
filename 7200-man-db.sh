#!/bin/sh

source config_lfs.sh

cd $LFS_SRC
tar_ball=man_db-2.3.10.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make nls=off
make nls=off install

popd

# After deployment
rm -rf $dir_name
