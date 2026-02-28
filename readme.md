# Universal Fish Shell Installer

**Author:** Porkeat

Automated script to install and configure **Fish shell**, **Fisher plugin manager**, and essential plugins on Linux distributions. Includes setup for **Tide prompt**, Node.js version management, FZF integration, and optional fun utilities like Spotify control.

---

## Features

* Detects Linux distribution automatically.
* Installs required packages: `fish`, `git`, `curl`, `fzf`, `nodejs`, `npm`.
* Installs **Fisher** plugin manager for Fish.
* Installs essential Fish plugins:

  * `jorgebucaran/fish-nvm` – Node Version Manager for Fish.
  * `jethrokuan/fzf` – FZF integration.
  * `jethrokuan/z` – Directory jumping.
  * `PatrickF1/fzf.fish` – FZF enhancements.
  * `IlanCosman/tide@v5` – Tide prompt theme (similar to Agnoster).
  * `jethrokuan/fish-autosuggestions` – Autosuggestions.
  * `jethrokuan/fish-vi-mode` – Vi keybindings.
  * `ilancosman/fish-spotify` – Optional fun plugin to control Spotify.
* Configures Tide as the default prompt.
* Backups existing `config.fish` automatically.
* Sets Fish as the default shell (with sudo if available).

---

## Supported Linux Distributions

* **Debian-based:** Ubuntu, Debian, Linux Mint, Pop!_OS, Elementary OS, Zorin OS
* **RedHat-based:** Fedora, RHEL, CentOS, Rocky, AlmaLinux
* **Arch-based:** Arch Linux, Manjaro, EndeavourOS, Garuda
* **SUSE:** openSUSE, SLES
* **Gentoo**
* **Void Linux**
* **Alpine Linux**
* Other distros: manual installation required.

---

## Prerequisites

* Bash shell
* sudo access (optional, for changing default shell and installing packages)
* Internet connection

---

## Installation

1. Download or clone the script:

```bash
wget https://your-repo-link/fish-installer.sh -O fish-installer.sh
chmod +x fish-installer.sh
```

2. Run the script:

```bash
./fish-installer.sh
```

3. Follow the prompts:

* The script will backup your existing `config.fish`.
* Fisher and all listed plugins will be installed or updated.
* Fish may be set as your default shell automatically.
* You will be asked if you want to launch Fish immediately.

4. Log out and log back in, or run:

```bash
exec fish
```

---

## Manual Steps if Needed

If the script cannot set Fish as the default shell:

```bash
chsh -s $(which fish)
```

Then log out and log back in.

---

## Updating Fish Plugins

To update Fisher and all plugins manually:

```bash
fish -c "fisher update"
```

---

## Backup & Restore

* Existing `config.fish` is backed up automatically:

```bash
~/.config/fish/config.fish.backup.YYYYMMDDHHMMSS
```

* To restore, copy the backup over:

```bash
cp ~/.config/fish/config.fish.backup.YYYYMMDDHHMMSS ~/.config/fish/config.fish
```

---
