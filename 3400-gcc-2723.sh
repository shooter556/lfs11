#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=gcc-2.7.2.3.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --host=i686-linux-gnu --prefix=/usr/gcc2723 --enable-shared
ln -sv /usr/bin/gcc /usr/bin/cc
make LANGUAGE=c
make stage1
make CC="stage1/xgcc -Bstage1/" CFLAGS="-g -O2"
make stage2
make CC="stage2/xgcc -Bstage2/" CFLAGS="-g -O2"
make compare
make install CC="stage2/xgcc -Bstage2/" CFLAGS="-g -O2"

popd

# After deployment
rm -rf $dir_name
