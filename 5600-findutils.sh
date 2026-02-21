#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=findutils-4.1.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
chmod -R u+w *
Sed_fly '/^CFLAGS/s/$/ -D_GNU_SOURCE/' find/Makefile
Sed_fly '/^char \*str/s/^/\/\//' lib/nextelem.c
Sed_fly '/^char \*str/s/^/\/\//' find/fstype.c
Sed_fly '/^char \*str/s/^/\/\//' find/parser.c
Sed_fly '/^char \*str/s/^/\/\//' xargs/xargs.c
Sed_fly 's/basename/basename2/g' find/defs.h
Sed_fly 's/basename/basename2/g' find/util.c
make
make install

popd

# After deployment
rm -rf $dir_name
