#!/bin/bash
# Author  : William McKeehan
# Date    : 31 December 2026
# Purpose : Install APRS & Packet (aprs-kiss-app)
set -e
trap 'last_command=$current_command; current_command=$BASH_COMMAND' DEBUG
trap 'et-log "\"${last_command}\" command failed with exit code $?."' ERR

. ./env.sh
. ../overlay/opt/emcomm-tools/bin/et-common

APP=aprs-kiss
VERSION=2.18.0
DOWNLOAD_FILE="${APP}_${VERSION}_amd64.deb"
SHA256=f366e2571639fd05d7620611756c42ee8228a7bac80e2e7da227191bd2cb7ffa
DESKTOP_FILE=/usr/share/applications/io.github.michalsiman.aprs_kiss_app.desktop

et-log "Installing ${APP} ${VERSION}..."

if [[ ! -e ${ET_DIST_DIR}/${DOWNLOAD_FILE} ]]; then

  URL="https://github.com/michalsiman/aprs-kiss-app/releases/download/v${VERSION}/${DOWNLOAD_FILE}"

  et-log "Downloading ${APP}: ${URL}"
  download_with_retries ${URL} ${DOWNLOAD_FILE} ${SHA256}
  mv -v ${DOWNLOAD_FILE} ${ET_DIST_DIR}
fi

# Use apt rather than dpkg so that the runtime dependencies are resolved.
DEBIAN_FRONTEND=noninteractive apt install "${ET_DIST_DIR}/${DOWNLOAD_FILE}" -y

et-log "Updating launcher to use the EmComm Tools wrapper..."
sed -i 's|^Exec=.*|Exec=/opt/emcomm-tools/bin/et-aprs-kiss start|' ${DESKTOP_FILE}
