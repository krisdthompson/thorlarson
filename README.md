# thor-stor
ThorLarson.com for Dad

## WARNING: this source is stale

This repo does not reproduce the live thorlarson.com. Several obits pages
that are live on the site have no source here, and some memorial media is
not kept in this repo. Hugo builds `public/` from `content/` only, so a
build of this tree, published, would delete those live memorial pages,
and the build itself would succeed with no sign of the loss.

The live site is published from its complete built tree, not from a build
of this repo. So:

- `build.sh` refuses unless `THORLARSON_STALE_SOURCE_OK=1` is set, and then
  only for a local preview. Never publish that output.
- `publish.sh` stops if `build.sh` refuses.
- Before this source can be built and published again, back-port the
  missing pages into `content/` and check that every live page is present
  in `public/`.
