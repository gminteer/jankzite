#!/bin/bash

set -ouex pipefail

/ctx/01-base-setup.sh
/ctx/02-degnome.sh
/ctx/03-desktop-core.sh
/ctx/04-cli-bling.sh
/ctx/05-devtools.sh
/ctx/06-misc.sh
