#!/bin/sh

set -e

DEST="${DEST:-blackarch.org:/var/www/blackarch/}"

main()
{
  cd "$(dirname "$0")"
  git checkout -q -- src/data/tools
  git clean -fdq src/data/tools
  git pull --ff-only
  pnpm install --frozen-lockfile
  pnpm sync:tools
  pnpm build
  rsync \
    --chown 'www:www' \
    --chmod "a+rX,ug+w" \
    -avzzl \
    src/.vitepress/dist/ "root@${DEST}"
  exit
}

main
