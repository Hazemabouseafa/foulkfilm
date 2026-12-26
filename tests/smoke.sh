#!/usr/bin/env bash
set -eu
# Disposable stack. Never use the live project or its volumes.
export COMPOSE_PROJECT_NAME="foulk_test_$$"
trap 'docker compose down -v' EXIT

tmp=$(mktemp -d)
export DB_PASSWORD="$(openssl rand -hex 24)"
docker compose config --quiet
docker compose up -d --build
docker compose exec -T wordpress sh -c 'for f in /opt/foulk-film/*.php; do php -l "$f" || exit 1; done'
host=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "$(docker compose ps -q wordpress)")
base="http://$host"
curl --retry 20 --retry-all-errors --retry-delay 2 -fsS "$base/wp-admin/install.php" > /dev/null
secret="$(openssl rand -hex 24)"
curl -fsS "$base/wp-admin/install.php?step=2" -d "weblog_title=Foulk&user_name=ci_test&admin_password=$secret&admin_password2=$secret&admin_email=ci@example.org&blog_public=0" > /dev/null
curl -fsSL "$base/" > $tmp/home
grep -q 'testiQuote' $tmp/home
curl -fsSL "$base/docclass" > $tmp/program
grep -q 'ffBook' $tmp/program
curl -fsSL "$base/docclass-19" > $tmp/guide
grep -q 'ffScheduleList' $tmp/guide
nonce=$(sed -n 's/.*"nonce":"\([^"]*\)".*/\1/p' $tmp/home | tail -1)
test -n "$nonce"
curl -fsS "$base/index.php?rest_route=/foulk/v1/event" -d "_wpnonce=$nonce&visitor=$(openssl rand -hex 16)&page=home&event=view"
