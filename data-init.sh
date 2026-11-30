#!/bin/sh
# Prepara /data (Volume do Railway) antes do nginx subir:
# cria as pastas, um todos.json vazio na primeira vez e dá permissão ao nginx.
set -e
mkdir -p /data/history /data/.tmp
[ -f /data/todos.json ] || echo '{"items":[]}' > /data/todos.json
chown -R nginx:nginx /data
