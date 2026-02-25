#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=$(ls $(Get_src_file $0)*)
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --enable-static-link
make
cp bash $LFS/bin
cd $LFS/bin
ln -sv bash sh

popd

# After deployment
rm -rf $dir_name
