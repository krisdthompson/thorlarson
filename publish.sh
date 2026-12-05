#!/bin/bash

# rm existing folder

# run build script
./build.sh || { echo "publish.sh: build refused or failed; nothing published" >&2; exit 1; }

# rsync to kttex
rsync -avz --delete --progress public/* rocks:/var/www/sites/thorlarson
