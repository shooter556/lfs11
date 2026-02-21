#!/bin/sh
set -eu

source config.sh

cd $LFS_SRC
tar_ball=gcc-2.95.2.tar.gz
dir_name=$(Get_dir $tar_ball)
tar xzf $tar_ball

# Begin deployment
#pushd $dir_name

mkdir -p gcc-build
cd gcc-build
../gcc-2.95.2/configure --prefix=/usr --enable-shared
make bootstrap

#popd

# After deployment
#rm -rf $dir_name
cat > $LFS/root/test.c << 'EOF'
// Begin test.c
#include <stdio.h>
int main() {
   printf("Hello World!\n");
   return 0;
}
// End test.c
EOF

cat > $LFS/root/test2.c << 'EOF'
// Begin test2.c
#include <iostream.h>
int main() {
   cout << "Hello World!" << endl;
   return 0;
}
// End test2.c
EOF
