#!/bin/sh
set -eu

source config_lfs.sh

cd $LFS_SRC
tar_ball=sh-utils-2.0.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

./configure
make
cd src
for i in date echo false pwd sleep stty su true uname; do
    cp -v $i /bin
done
for i in chroot; do
    cp -v $i /sbin
done
for i in basename dirname env expr factor groups id logname nice nohup pathchk \
    printenv printf seq tee test tty uptime users who whoami yes; do
    cp -v $i /usr/bin
done

popd

# After deployment
rm -rf $dir_name
