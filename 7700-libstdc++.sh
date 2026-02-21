#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=libstdc++-2.90.6.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
cd src
ln -sv ../bits bits
ln -sv ../backward backward
ln -sv ../ext ext
ln -sv ../shadow shadow
cp -v ../stl/bits/* bits
cp -v ../stl/backward/* backward
cp -v ../stl/ext/* ext
cd ..
make install

popd

# After deployment
rm -rf $dir_name
