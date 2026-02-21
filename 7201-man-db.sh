#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=man_db-2.3.10.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure --with-db=gdbm
Sed_fly '/^extern char \*strsep/s/^/\/\//' include/manconfig.h
make nls=off
Sed_fly '/^man_install_flags/s/-o man/-o root/' include/Defines
make install

popd

# After deployment
rm -rf $dir_name
