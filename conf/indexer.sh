#!/bin/bash
# Lancé par /etc/cron.d/__APP__ pour réindexer les cores et ROMs
set -e
export PATH="__NODEJS_DIR__:$PATH"
coffee="__INSTALL_DIR__/node_modules/.bin/coffee"

cd __INSTALL_DIR__/assets/frontend/bundle/
"$coffee" ../../../indexer > .index-xhr
cd __INSTALL_DIR__/assets/cores
"$coffee" ../../indexer > .index-xhr
