#!/bin/sh
set -eu

source config.sh

${LFTP_APP} -c "open ftp://${FTP_TARGET}; mirror --verbose ${CODE_SOURCE_DIR} ${CODE_TARGET_DIR}"
