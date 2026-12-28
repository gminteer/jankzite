#!/bin/bash

set -ouex pipefail

/ctx/00-env-setup.sh
/ctx/01-brand.sh
/ctx/02-degnome.sh
/ctx/03-desktop-core.sh
/ctx/04-cli-bling.sh
/ctx/05-devtools.sh
/ctx/06-cleanup.sh
