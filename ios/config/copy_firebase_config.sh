#!/bin/sh
# Copies the Firebase file of the flavor being built into the app.
# Without the file the app is built with Firebase switched off.
set -eu
source_file="${SRCROOT}/config/${APP_FLAVOR}/GoogleService-Info.plist"
target="${BUILT_PRODUCTS_DIR}/${UNLOCALIZED_RESOURCES_FOLDER_PATH}/GoogleService-Info.plist"
if [ -f "${source_file}" ]; then
  cp "${source_file}" "${target}"
else
  rm -f "${target}"
  echo "note: no GoogleService-Info.plist for ${APP_FLAVOR}"
fi
