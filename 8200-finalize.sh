#!/bin/sh
set -eu

source config_lfs.sh

cat > /etc/profile << 'EOF'
# /etc/profile
export TERM=xterm
export PATH="/bin:/usr/bin:/sbin:/usr/sbin"
export PS1='[\u@\h] \w \$ '
umask 022
EOF

cat > /root/.bash_profile << 'EOF'
export PATH=$PATH:/usr/local/bin:/usr/local/sbin

alias ll='ls -la'
EOF

cat > /etc/fstab << 'EOF'
/dev/hda1 none swap sw 0 0
/dev/hda2 / ext2 defaults 0 1
proc /proc proc defaults 0 0
EOF
