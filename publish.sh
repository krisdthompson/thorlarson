#!/bin/bash

# rm existing folder

# run build script
./build.sh

# rsync to kttex
rsync -avz --delete --progress public/* rocks:/var/www/sites/thorlarson
