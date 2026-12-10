#!/usr/bin/env bash
set -eu

RELEASE_REPO="pdomain/pdomain-ocr-trainer-spa"

# shellcheck source=scripts/release-common.sh
. "$(dirname "$0")/release-common.sh"
pdomain_release_main "$@"
