#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=$(ls $(Get_src_file $0)*)
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
pushd $dir_name

mv src/Makefile src/Makefile.bak
START_LINE=$(($(wc -l < src/Makefile.bak) -3))
{
    echo "ROOT = $LFS"
    sed "${START_LINE},\$s|/dev/initctl|\$(ROOT)/dev/initctl|g" src/Makefile.bak
} > src/Makefile
cd src
make LDFLAGS=-static
make install
cd ..

popd

# After deployment
rm -rf $dir_name
mkdir -p $LFS/usr/lib
