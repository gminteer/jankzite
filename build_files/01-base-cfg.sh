#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="

set -xeuo pipefail

dnf5 config-manager setopt terra.enabled=1

FEDORA_VERSION="$(rpm -E %fedora)"
BUILD_DATE="$(date +%Y%m%d)"
SUPPORT_END="$(date -d tomorrow +%Y%m%d)"
IMAGE_VERSION="${FEDORA_VERSION}.${BUILD_DATE}-${GIT_SHA:-local}"
NAME=Jankzite

sed -i -E \
    -e "s|^NAME=.*|NAME=\"$NAME\"|" \
    -e "s|^PRETTY_NAME=.*|PRETTY_NAME=\"$NAME\"|" \
    -e "s|^ID=.*|ID=\"$IMAGE_NAME\"|" \
    -e "s|^LOGO=.*|LOGO=\"${IMAGE_NAME}-logo\"|" \
    -e "s|^HOME_URL=.*|HOME_URL=\"https://github.com/$REPO_ORGANIZATION/$IMAGE_NAME\"|" \
    -e "s|^DOCUMENTATION_URL=.*|DOCUMENTATION_URL=\"https://github.com/$REPO_ORGANIZATION/${IMAGE_NAME}#README\"|" \
    -e "s|^SUPPORT_URL=.*|SUPPORT_URL=\"https://github.com/$REPO_ORGANIZATION/$IMAGE_NAME/issues\"|" \
    -e "s|^BUG_REPORT_URL=.*|BUG_REPORT_URL=\"https://github.com/$REPO_ORGANIZATION/$IMAGE_NAME/issues\"|" \
    -e "s|^SUPPORT_END=.*|SUPPORT_END=\"$SUPPORT_END\"|" \
    -e "s|^OSTREE_VERSION=.*|OSTREE_VERSION=\"$IMAGE_VERSION\"|" \
    -e "s|^BUILD_ID=.*|BUILD_ID=\"Latest (F${IMAGE_VERSION})\"|" \
    -e "s|^BOOTLOADER_NAME=.*|BOOTLOADER_NAME=\"$NAME Latest (F${IMAGE_VERSION})\"|" \
    -e "s|^IMAGE_ID=.*|IMAGE_ID=\"$IMAGE_NAME-$IMAGE_VERSION\"|" \
    /usr/lib/os-release

cat >/usr/share/ublue-os/image-info.json <<EOF
{
    "image-name": "$IMAGE_NAME",
    "image-vendor": "$REPO_ORGANIZATION",
    "image-ref": "ostree-image-signed:docker://ghcr.io/$REPO_ORGANIZATION/$IMAGE_NAME:$IMAGE_TAG",
    "image-tag": "$IMAGE_TAG",
    "image-branch": "latest",
    "base-image-name": "silverblue",
    "fedora-version": "45",
    "version": "$IMAGE_VERSION"
}
EOF

# (swiped from https://github.com/tedohayer/aerinite/blob/main/build_files/build.sh)
python3 - <<'PY'
import json
p = "/etc/containers/policy.json"
policy = json.load(open(p))
policy["transports"].setdefault("docker", {})["ghcr.io/jankzone/jankzite"] = [{
    "type": "sigstoreSigned",
    "keyPaths": ["/etc/pki/containers/jankzite.pub"],
    "signedIdentity": {"type": "matchRepository"},
}]
json.dump(policy, open(p, "w"), indent=4)
PY
