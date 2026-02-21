#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=perl5.005_03.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

sh Configure -des \
  -Dso=none \
  -Dldflags='-L/usr/local/lib -static' \
  -Dusedl=n
make
cp -v perl $LFS/usr/bin

popd

# After deployment
rm -rf $dir_name
