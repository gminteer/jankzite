# Jankzite

A rough Work In Progress of what will eventually be an opinionated spin on Bazzite with Noctalia as the default shell.

## Getting janky

Here be dragons. This all works on my machine, and so far my (limited) testing in VMs seems pretty solid, but don't bet the farm on it just yet. I also haven't tested rebasing from other ublue OSes (just bazzite and bazzite-gnome)

1. Rebase to Jankzite by running `rpm-ostree rebase ostree-image-signed:docker://ghcr.io/jankzone/jankzite`

2. Reboot when prompted.

3. ~~Optional, but recommended:~~ don't log in graphically after the reboot. Hit Ctrl-Alt-F2 to get to a console session, log in, and run `/usr/libexec/unjank_dotfiles.sh`, this will
    - copy the system config into your homedir (existing files get moved to `~/backup/`)
    - move old gnome/kde config files and local/share data into `~/backup`
    - install the vscode theme and configure vscode to use noctalia's colors
    - install the python library the umbriel cursors plugin needs
    - enable passwordless noctalia-greeter sync

## What it is/does

The base is currently bazzite-nvidia-gnome-open, with most of gnome's core stripped out (sorry `rom-properties` got dropped because it doesn't support Luciole)

Then a bunch of stuff gets added:

- Noctalia, Noctalia Greeter, Umbriel, and Luciole
- libvirt-desktop and qemu
- fcitx5 and mozc
- vscode
- kitty
- terminal bling (atuin, bat, bat-extras, cowsay, dysk, eza, fd-find, fortune, fzf, inxi, micro, ripgrep, starship, television, ugrep, zoxide, lolcrab, tealdeer, lazyjournal, snitch, isd)
- Gruvbox-Plus icons
- Cascadia Code NF
- (hopefully sane) global default config

On first boot there's a oneshot service (see `/usr/libexec/unjank_flatpaks.sh` for details) that will remove pretty much all of the KDE bazzite pre-installed flatpaks and several of the GNOME pre-installed flatpaks, then install the Jankzite flatpak default set:

- Flatseal
- Proton Tricks
- ProtonPlus
- Vesktop
- Gear Lever
- Distro Shelf
- GNOME archive tool, text editor, image viewer, audio player, video player, PDF viewer, character map, font viewer, log viewer, disk usage analyzer, clock
- Mission Center
- Virtual Machine Manager
- Fedora Media Writer

## CLI cheatsheet for old Unix heads

A couple of the core unix utils have been aliased over:

- `ls` -> `eza`, a lot of the common `ls` aliases are there and map to their eza equivalents (`l.`, `l1`, `ll`)

- `*grep` -> `ug`

- `man` -> `batman`

A couple of others have been aliased for default options:

- `cp` -> `cp -v`
- `mv` -> `mv -v`
- `rm` -> `rm -Iv`

- `del` and `undel` are just aliases to `trash-put` and `trash-restore`

Other than that:

- `ctrl-T` runs television, which is a fuzzy thing finder `tv list-channels` to see all the things you can browse through. You can hit `ctrl-T` again to change the channel.

- `fd` is a better `find`

- `inxi` is an easy way to get hardware/system info

- `ripgrep` lets you search multiple files for a given string easily

- `isd` gives you a TUI for systemd units

- `lazyjournal` is a decent journal viewer

- `snitch` is a better `netstat`

## Janky things

- Templating is turned on out of the box for everything supported and shipped, but discord and firefox need a bit of manual intervention:
  - in vesktop, log in then pick one of the three Noctalia themes in vencord settings.
  - in firefox, open the settings for the pywalfox extension and click on the sync button.

- I injected a font config at priority "1 higher than it should be" to set default `sans`, `serif`, and `monospace` fonts (`/etc/fonts/conf.d/70-default-generic-fonts.conf`). Default `sans` is `Adwaita Sans`, `serif` is `Noto Serif` (because I don't have a license to ship `Book Antiqua`), and `monospace` is `Cascadia Code NF`

- Since I'm not building installer ISOs, rebasing will likely result in homedirs with some unneeded / stale config files. More importantly, you don't automatically get files from `/etc/skel`. Manual homedir janitorial work is recommended. Running `super` + `/apps` to set default apps is also recommended. An experimental script to automate the cleanup is in `/usr/libexec/unjank_dotfiles.sh`, not recommended if your system is lived in and not an instant swap from freshly installed mainline Bazzite, but won't actually delete anything (it'll move cruft to `~/backup`) and could be a reasonable start on manually reconciling your dotfiles.

- The system is rigged to run fish instead of bash if bash is being run as an interactive session by UID 1000, set DONT_FISH to anything in your environment to bypass it (`/etc/profile.d/zz-go-fish.sh`)

- There's a oneshot script that pokes holes in the flatpak default sandbox in the hopes of exposing theme data to flatpak apps

- There's no noctalia widget for setting idle timeouts. The default config shuts off the screen after 5 minutes of inactivity. Configure your idle to lockscreen / idle to screen off parameters with a text editor in your `~/.config/noctalia/config.toml` like a proper nerd.

- The umbriel keybinds widget works perfectly fine on my system, but it's fucked in the VMs I've tested it in and I'm not sure why yet.

## Other notes

- oo7 is installed and hooked into greetd for secret storage. Seahorse a/k/a "Passwords and keys" is the GUI for sticking passphrases in your keyring to unlock gpg/ssh keys at login if you're into that.

- Default input mode: `right-alt` is set to compose, fcitx5 runs at login, and `mozc` is enabled by default. This means pressing ctrl+space with a focused text input field will flip between latin / romaji input, pressing `super+grave` will show fcitx's quick phrase tool (emoji picker), and pressing `right-alt`, `$MODIFIER`, `$BASE_CHAR` in sequence will get you [all sorts of wacky glyphs](https://en.wikipedia.org/wiki/Compose_key).

- I didn't add a panel button for the default apps plugin, because it adds a launcher provider so you can get to it by hitting super, then typing '/apps'

- There's additional / manual setup if you want to sync noctalia settings back to the greeter that hasn't been automated. see the [docs](https://docs.noctalia.dev/greeter/sync/) for instructions

## Roadmap

Things that should probably happen:

- make sure theme application is consistent across
  - local GTK/QtWidget/QML apps ☑️
  - GTK/QtWidget/QML flatpaks ☑️
  - supported CLI tools ☑️

- rebrand it so it stops identifying as "Bazzite" ☑️

- continue to inflict my styles upon the system

- write some noctalia plugins to integrate system better
  - providers for:
    - bazaar ☑️ (there's a community plugin already)
    - portal entries ❌ (i'm gonna wait until portal v2 comes out before doing anything in that direction)
    - ujust scripts ☑️ (baked it into the image; I'm not sure there's much point in submitting it to community plugins just yet)
  - maybe a widget that talks to bazzite updater? ❌ (to what end?)
