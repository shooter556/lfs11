#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=netkit-telnet-0.16.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
Sed_fly '1i\
extern "C" int tgetent(char *, const char *);' telnet/telnet.cc
make
make install

popd

# After deployment
rm -rf $dir_name
