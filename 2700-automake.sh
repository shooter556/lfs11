#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=automake-1.4.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
cp -v automake $LFS/usr/bin
cp -v aclocal $LFS/usr/bin
rm -rf $LFS/usr/share
mkdir -p $LFS/usr/share/automake
for i in config.guess config.sub install-sh mdate-sh missing mkinstalldirs elisp-comp ylwrap acinstall *.am
do
cp -v $i $LFS/usr/share/automake
done
mkdir -p $LFS/usr/share/aclocal
cp -v m4/*.m4 $LFS/usr/share/aclocal

popd

# After deployment
rm -rf $dir_name
