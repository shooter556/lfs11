#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=shadow-19990827.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
make install
for i in limits login.access login.defs.linux shells suauth; do
    cp -v etc/$i /etc
done
mv /etc/login.defs.linux /etc/login.defs

popd

# After deployment
rm -rf $dir_name
