#!/bin/sh
set -eu

source config.sh

cp -avf /dev $LFS
mkdir -p --verbose $LFS_SRC
${LFTP_APP} -c "open ftp://${FTP_TARGET}; set ftp:passive-mode on; mirror --verbose $SOURCE_DIR $LFS_SRC"
