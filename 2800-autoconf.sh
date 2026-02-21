#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=autoconf-2.13.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
for i in autoconf autoheader autoreconf autoscan autoupdate ifnames
do
cp -v $i $LFS/usr/bin
done
mkdir -p $LFS/usr/share/autoconf
cp -v *.m4* $LFS/usr/share/autoconf
for i in acconfig.h acfunctions acheaders acidentifiers acprograms acmakevars
do
cp -v $i $LFS/usr/share/autoconf
done

popd

# After deployment
rm -rf $dir_name
