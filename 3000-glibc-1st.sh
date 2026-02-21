#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=glibc-2.1.2.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

glibc_crypt=glibc-crypt-2.1.tar.gz
glibc_linuxthreads=glibc-linuxthreads-2.1.2.tar.gz
tar xzf $glibc_crypt -C $dir_name
tar xzf $glibc_linuxthreads -C $dir_name

# Begin deployment
pushd $dir_name

./configure --with-gnu-binutils --enable-shared --enable-add-ons=linuxthreads,crypt
cat > configparms << 'EOF'
# Begin configparms
prefix=/usr
slibdir=/lib
sysconfdir=/etc
# End configparms
EOF
make

popd

# After deployment
#rm -rf $dir_name
echo "The next script needs to be run under LFS system."
