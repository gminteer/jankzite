#!/usr/bin/env bash

echo "::group:: ===$(basename "$0")==="

set -xeuo pipefail

dnf5 config-manager setopt terra.enabled=1

cp -avf "/ctx/system_files"/. /

# enable systemd oneshots
systemctl enable jankzite-flatpak-cleanup.service
systemctl enable jankzite-flatpak-theme-overrides.service

# add jankzite cosign key to policy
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
