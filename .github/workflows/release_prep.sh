#!/usr/bin/env bash

set -o errexit -o nounset -o pipefail

TAG=${1:-${GITHUB_REF_NAME}}
PREFIX="immutable_test-${TAG:1}"
ARCHIVE="immutable_test-$TAG.tar.gz"

git archive --format=tar --prefix=${PREFIX}/ ${TAG} | gzip > $ARCHIVE
SHA=$(shasum -a 256 $ARCHIVE | awk '{print $1}')

echo "trial release, sha256 ${SHA}"
