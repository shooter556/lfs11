#!/bin/sh

source config.sh

cd $LFS_SRC
tar_ball=findutils-4.1.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
mv -v find/defs.h find/defs.h.bak
sed '/basename/s/basename/basename2/' find/defs.h.bak > find/defs.h
mv -v find/util.c find/util.c.bak
sed '/basename/s/basename/basename2/' find/util.c.bak > find/util.c
mv -v lib/regex.c lib/regex.c.bak
sed 's/re_max_failures/re_max_failures_sed/g' lib/regex.c.bak > lib/regex.c
make LDFLAGS="-static" CFLAGS="-D_GNU_SOURCE"
cp -v find/find $LFS/usr/bin

popd

# After deployment
rm -rf $dir_name
