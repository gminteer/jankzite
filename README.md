# Jankzite

A rough Work In Progress of what will eventually be an opinionated spin on Bazzite with Noctalia as the default shell.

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

Halfway reasonable global configs should be provided for everything, missing default configs are definitely a bug.

## Janky things

- Templating is turned on out of the box for everything supported and shipped, but in most cases you'll need to create local versions of config files and/or take some additional steps to get it working. See the links in the templates section of noctalia control center for details.

- The system umbriel config includes `~/.config/umbriel/noctalia.toml` if it exists, so don't include it in your local umbriel config if you're including the system config

- I injected a font config at priority "1 higher than it should be" to set default `sans`, `serif`, and `mono` fonts (`/etc/fonts/conf.d/70-default-generic-fonts.conf`). Default `sans` is `Adwaita Sans`, `serif` is `Noto Serif` (because I don't have a license to ship `Book Antiqua`), and `mono` is `CaskaydiaCove Nerd Font`

- Since I'm not building installer ISOs, rebasing will likely result in homedirs with some unneeded / stale config files. More importantly, you don't automatically get files from `/etc/skel`. Manual homedir janitorial work is recommended. Running `super` + `/apps` to set default apps is also recommended.

- There's something I haven't figured out in my qt6ct-kde setup and QT apps don't get the color theme applied until you manually do it in qt6ct.

- The system is rigged to run fish instead of bash if bash is being run as an interactive session by UID 1000, set DONT_FISH to anything in your environment to bypass it (`/etc/profile.d/ZZ-go-fish.sh`)

- Starship doesn't actually support xdg config dirs, so if you want to customize your starship prompt, make sure to unset `STARSHIP_CONFIG` in your `~/.config/fish/config.fish`.

- There's a oneshot script that pokes holes in the flatpak default sandbox in the hopes of exposing theme data to flatpak apps, and another one that removes a couple of the default `bazzite-gnome` flatpaks (most importantly the gnome editor gets dropped and the [Kate](https://apps.kde.org/kate/) flatpak gets installed and given host fs access)

- There's no noctalia/umbriel widget for setting idle timeouts. The default config shuts off the screen after 5 minutes of inactivity.

## Other notes

- oo7 is installed and hooked into greetd for secret storage.

- Default input mode: `right-alt` is set to compose, fcitx5 runs at login, and `mozc` is enabled by default. This means pressing ctrl+space with a focused text input field will flip between latin / romaji input, and pressing `right-alt`, `$MODIFIER`, `$BASE_CHAR` in sequence will get you [all sorts of wacky glyphs](https://en.wikipedia.org/wiki/Compose_key).

- I didn't add a panel button for the default apps plugin, because it adds a launcher provider so you can get to it by hitting super, then typing '/apps'

- There's additional / manual setup if you want to sync noctalia settings back to the greeter that hasn't been automated. see the [docs](https://docs.noctalia.dev/greeter/sync/) for instructions

## Roadmap

Things that should probably happen:

- make sure the template has all the configuration needed so that the user gets dropped into noctalia shell with reasonable defaults

- rebrand it so it stops identifying as "Bazzite"

- inject my dotfiles and general styles into /etc/skel amd /etc/xdg

- write some kind of onboarding script to push default user configs to rebased user accounts
