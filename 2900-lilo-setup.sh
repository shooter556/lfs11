#!/bin/sh
set -eu

source config.sh

cat >> /etc/lilo.conf << EOF
image=/boot/lfskernel
   label=lfs
   root=$ROOT_PAR
   append="rw"
EOF

lilo
