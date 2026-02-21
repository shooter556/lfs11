#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=gzip-1.2.4a.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make LDFLAGS=-static
for i in gzexe zdiff zforce zgrep zmore znew
do
mv -v $i.in $i
done
for i in gunzip gzexe gzip zcat zdiff zforce zgrep zmore znew
do
cp -v $i $LFS/bin
done

popd

# After deployment
rm -rf $dir_name
