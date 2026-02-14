#!/bin/sh

source config.sh

cat >> /etc/lilo.conf << EOF
image=/boot/lfskernel
   label=lfs
   root=$ROOT_PAR
   append="rw"
EOF

lilo
