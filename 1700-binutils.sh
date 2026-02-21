#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=binutils-2.9.1.0.22b.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make LDFLAGS=-all-static
cp -v gas/as-new $LFS/usr/bin/as
cp -v gas/gasp-new $LFS/usr/bin/gasp
cp ld/ld-new $LFS/usr/bin/ld
for i in addr2line ar c++filt objcopy objdump ranlib size strings
do
cp -v binutils/$i $LFS/usr/bin
done
cp -v binutils/nm-new $LFS/usr/bin/nm
cp -v binutils/strip-new $LFS/usr/bin/strip

popd

# After deployment
rm -rf $dir_name
