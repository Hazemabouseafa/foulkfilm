#!/bin/sh
set -eu
# Update the managed theme on each deploy, including when wp_data already exists.
theme=/var/www/html/wp-content/themes/foulk-film
mkdir -p "$theme"
cp -R /opt/foulk-film/. "$theme/"
chown www-data:www-data /var/www/html/wp-content /var/www/html/wp-content/themes
chown -R www-data:www-data "$theme"
exec docker-entrypoint.sh "$@"

