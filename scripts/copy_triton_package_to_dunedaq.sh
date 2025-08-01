#!/bin/bash

set -euo pipefail

if [[ -z $DBT_AREA_ROOT ]]; then
    echo "ERROR: You have not setup a DUNE DAQ environment. Exiting..."
    exit 1
fi

if [[ ! -d $DBT_AREA_ROOT/.spack ]]; then
    echo "ERROR: Your local DUNE DAQ area does not have a .spack/ directory."
    echo "You need to create a DUNE DAQ area using the '-s' option for local spack development."
    echo "Exiting..."
    exit 2
fi

HERE=$(cd $(dirname $(readlink -f ${BASH_SOURCE})) && pwd)

PACKAGE_PATH="${HERE}/../packages"
echo "$PACKAGE_PATH"

for pkg in triton py-geventhttpclient; do
    echo "Copying $PACKAGE_PATH/$pkg to $DBT_AREA_ROOT/.spack/spack-repo/packages/"
    cp -r "$PACKAGE_PATH/$pkg" "$DBT_AREA_ROOT/.spack/spack-repo/packages"
done

echo "Done."
