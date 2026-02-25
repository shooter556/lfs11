#!/bin/sh
set -eu
set -eu

source config.sh

${LFTP_APP} -c "open ftp://${FTP_TARGET}; set ftp:passive-mode on; mirror --no-recursion --verbose ${CODE_SOURCE_DIR} ${CODE_TARGET_DIR}"
