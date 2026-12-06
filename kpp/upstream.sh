#!/bin/bash
# OpenTTD's C++ that this branch is converted from: the commit kpp/upstream.txt names, fetched from REPOSITORY (this
# repository's path or URL) into DIR, a repository of that one commit on a branch named kpp. OpenTTD's version is then
# the commit's date, the branch and the commit (20261130-kpp-g5bf68af440), where a release tag of this repository that
# contains the commit would be it instead (20261205-kpp-g07182115a9~20, a tagged release's). kpp/convert.sh and the CI
# give DIR to run.sh, convert-windows.sh, ci.sh, ci-windows.sh and ci-convert.sh as OPENTTD.
# usage: kpp/upstream.sh REPOSITORY DIR
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
[ $# -eq 2 ] || { echo "usage: kpp/upstream.sh REPOSITORY DIR"; exit 2; }
U=$(cat "$HERE/upstream.txt")
[ -e "$2/.git" ] || git init -q "$2"
git -C "$2" fetch -q --no-tags --depth 1 "$1" "$U"
git -C "$2" checkout -q -B kpp "$U"
echo "OpenTTD's C++: $U in $2, version $(TZ=UTC0 git -C "$2" show -s --date=format-local:%Y%m%d --format=%cd HEAD)-kpp-g${U:0:10}"
