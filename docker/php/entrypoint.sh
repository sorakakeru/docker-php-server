#!/bin/bash
set -euo pipefail

DOCUMENT_ROOT="${APACHE_DOCUMENT_ROOT:-/var/www/project}"

# 想定外のパスを拒否
case "$DOCUMENT_ROOT" in
  /var/www/project|\
  /var/www/project/public_html|\
  /var/www/project/public|\
  /var/www/project/src)
    ;;
  *)
    echo "Invalid DocumentRoot: $DOCUMENT_ROOT" >&2
    exit 1
    ;;
esac

# 公開ディレクトリの存在確認
if [[ ! -d "$DOCUMENT_ROOT" ]]; then
  echo "DocumentRoot not found: $DOCUMENT_ROOT" >&2
  exit 1
fi

# ApacheのDocumentRootを書き換え
sed -ri \
  "s#DocumentRoot /var/www/html#DocumentRoot ${DOCUMENT_ROOT}#" \
  /etc/apache2/sites-available/000-default.conf

# Apacheをフォアグラウンドで起動
exec apache2-foreground
