#!/bin/bash
# STOP: this source is STALE. It does not reproduce thorlarson.com.
#
# Several obits pages that are live on thorlarson.com have no source in
# this repo, and some memorial photos, video and documents are not kept
# here at all. Hugo writes public/ from content/ only, so a build from
# this tree, published, would silently delete those live memorial pages.
# The live site is published from its built tree, never from this build.
#
# The build refuses unless you say you know this:
#   THORLARSON_STALE_SOURCE_OK=1 ./build.sh
# Use that only to preview locally. Never publish its output.

if [ "${THORLARSON_STALE_SOURCE_OK:-}" != "1" ]; then
  cat >&2 <<'MSG'
REFUSED: the thorlarson Hugo source is stale.
  Live obits pages on thorlarson.com have no source here, so publishing a
  build of this tree would delete memorial pages. See README.md.
  To build anyway for a local preview only:
    THORLARSON_STALE_SOURCE_OK=1 ./build.sh
MSG
  exit 3
fi

echo "WARNING: building a STALE source (THORLARSON_STALE_SOURCE_OK=1). Do not publish public/." >&2
hugo --baseURL https://thorlarson.com
