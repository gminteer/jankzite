# Jankzite Design Goals

## Coherent default configuration

- Changing the color theme in Noctalia should update all shipped applications, and most of the applications that have been installed after the fact, automatically, without user intervention.

## Modern CLI experience

- Ship modern replacements for crufty 90's/2000's era CLI tools

- Default to aliasing over ancient tools in interactive sessions

## Provide defaults, not policy

The default configuration should be a starting point, not a straightjacket.

- Prefer mutable directories for opinionated configuration choices

- Ensure mechanisms to override configuration set in immutable places exist

## Strike a middle ground between minimalism and batteries included

Bundle enough applications to provide a reasonable basic desktop experience, but avoid throwing the kitchen sink in. Jankzite should provide:
    - a desktop shell (compositor, panel, launcher)
    - secret management (browser secure storage, ssh / gpg keys)
    - a file manager
    - a web browser
    - an archive tool
    - basic media viewers/players (document/image/music/video)
