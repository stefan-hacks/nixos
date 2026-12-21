# ❄️ NixOS Fleet

> Flake-based NixOS with Home Manager. Four hosts — **ghost**, **titan**, **minimal**, **server** — built from focused, single-purpose modules with explicit per-host imports.

**Design rule:** every module does exactly what its filename says. If a module touches multiple unrelated systems, it gets split.

---

## Quick Reference

```bash
cd ~/.config/nixos

# Dry-run a host
nixos-rebuild build --flake .#ghost

# Activate on current machine
sudo nixos-rebuild switch --flake .#ghost

# Update inputs and rebuild
nix flake update
sudo nixos-rebuild switch --flake .#ghost

# Format the repo (normalizes _: syntax + runs treefmt)
nix fmt

# Lint and check for dead code
deadnix .
statix check

# Evaluate all flake checks
nix flake check

# Enter dev shell with quality tools
nix develop
```

---

## Architecture

**Explicit imports only.** No aggregator files. Every host lists exactly what it needs.

```
┌──────────────────────────────────────────────────────────────────────┐
│  FLAKE         flake.nix                                              │
│  ├── lib/mkHost.nix         → Shared nixosSystem + HM wiring         │
│  ├── lib/base-system.nix  → Shared stefan-hacks user account        │
│  └── lib/profiles/desktop.nix → Shared imports for desktop hosts     │
│                                                                      │
│  HOST          hosts/<host>/default.nix                               │
│  ├── hardware-configuration.nix   (generated, per-machine)           │
│  ├── sensors.nix                  (host-specific hardware quirks)    │
│  └── imports → ../../lib/profiles/desktop.nix + host-specific      │
│                                                                      │
│  SYSTEM        system-level/                                          │
│  ├── boot.nix, networking.nix, firewall.nix                          │
│  ├── locale.nix, logging.nix, maintenance.nix                        │
│  ├── desktop.nix, audio.nix, bluetooth.nix                          │
│  ├── theming.nix, flatpak.nix, nvf.nix                              │
│  ├── kanata.nix, virtualization.nix, printing.nix                    │
│  └── … one concern per file                                          │
│                                                                      │
│  USER          user-level/home-manager/stefan-hacks/                  │
│  ├── base.nix                 → HM entry point (imports + modules)     │
│  ├── hosts/<host>.nix         → Per-host HM config (GNOME, minimal)  │
│  ├── programs/                → bash, kitty, starship, atuin, etc.   │
│  └── gnome/                   → dconf settings                      │
└──────────────────────────────────────────────────────────────────────┘
```

| Layer | Responsibility |
|---|---|
| **Flake lib** | `mkHost.nix` wires `nixosSystem` + Home Manager for all 4 hosts. `base-system.nix` defines the shared user account. |
| **Host** | Hardware, LUKS, GPU drivers, hostname, explicit imports from `system-level/`. Thin wrapper — no hidden aggregators. |
| **System** | One-concern modules. Desktop hosts import desktop/audio/bluetooth/etc. Headless hosts import only core modules. |
| **User** | Dotfiles, program configs, shell aliases, GNOME dconf, ICC color profiles. Declarative via Home Manager with per-host entry points. |

**Desktop profile.** `ghost` and `titan` import `lib/profiles/desktop.nix` which bundles the ~25 common desktop modules. Host `default.nix` files then add host-specific extras (power.nix, sensors.nix, etc.). This keeps the bisect-friendly property without copy-paste drift.

---

## Repository Structure

```
~/.config/nixos/
├── flake.nix
├── flake.lock
├── README.md
│
├── lib/
│   ├── mkHost.nix              # Shared nixosSystem + HM wiring for all hosts
│   ├── base-system.nix         # Shared stefan-hacks user account
│   └── profiles/
│       └── desktop.nix         # Shared imports for ghost and titan (~25 modules)
│
├── hosts/
│   ├── ghost/
│   │   ├── default.nix             # Desktop profile + power.nix + hardware
│   │   ├── hardware-configuration.nix
│   │   └── disko-config.nix
│   ├── titan/
│   │   ├── default.nix             # Desktop profile + sensors.nix + hardware
│   │   ├── hardware-configuration.nix
│   │   ├── sensors.nix             # k10temp (no it87 — EC firmware limitation)
│   │   └── disko-config.nix
│   ├── minimal/
│   │   ├── default.nix             # Core-only imports (no desktop/audio/bluetooth)
│   │   ├── hardware-configuration.nix
│   │   └── disko-config.nix
│   └── server/
│       ├── default.nix             # Headless (core only)
│       ├── hardware-configuration.nix
│       └── disko-config.nix
│
├── system-level/                   # One concern per file
│   ├── audio.nix                   # PipeWire
│   ├── bluetooth.nix               # BlueZ + USB autosuspend fix for IMC 13d3:3621
│   ├── boot.nix                    # systemd-boot, kernel, initrd
│   ├── color-output.nix            # Context-aware terminal colorization (grc, bat, delta, ccze, glow, fx)
│   ├── desktop.nix                 # GNOME DE + extensions
│   ├── fail2ban.nix                # Intrusion prevention
│   ├── firewall.nix                # nftables rules
│   ├── flatpak.nix                 # Declarative system-wide flatpaks
│   ├── fwupd.nix                   # Firmware update daemon
│   ├── grc.nix                     # Generic Colouriser aliases for 80+ commands
│   ├── hardening.nix               # Security hardening (audit, usbguard, sysctl)
│   ├── kanata.nix                  # Keyboard remapping (KDL config)
│   ├── locale.nix                  # Timezone, locale, keymap
│   ├── logging.nix                 # Journald settings
│   ├── maintenance.nix             # Flake-based auto-upgrade, GC
│   ├── networking.nix              # NetworkManager + systemd fixes
│   ├── nix-settings.nix            # Nix daemon, flakes, registry, nixPath
│   ├── nvf.nix                     # Declarative Neovim (LSP, DAP, treesitter)
│   ├── packages.nix                # System-wide packages + nix tooling
│   ├── podman.nix                  # Declarative OCI containers
│   ├── power.nix                   # Laptop power: thermald, fstrim, tmp.cleanOnBoot
│   ├── printing.nix                # CUPS
│   ├── programs.nix                # fzf, mtr, gnupg agent
│   ├── sensors.nix                 # OpenRGB + OpenTabletDriver
│   ├── theming.nix                 # GDM login wallpaper (gnome-shell SCSS overlay)
│   └── virtualization.nix          # QEMU/KVM, virt-manager
│
├── assets/
│   └── icc/
│       └── ghost/                  # GNOME color calibration profiles
│
└── user-level/home-manager/stefan-hacks/
    ├── base.nix                  # HM entry point (imports programs + gnome)
    ├── hosts/
    │   ├── ghost.nix             # Desktop HM: GNOME + all programs
    │   ├── titan.nix             # Desktop HM: GNOME + all programs
    │   ├── minimal.nix           # Headless HM: core programs only
    │   └── server.nix            # Headless HM: core programs only
    ├── programs/
    │   ├── aliases.nix             # Bash aliases (10 categories)
    │   ├── atuin.nix               # Shell history sync
    │   ├── bash.nix                # ble.sh, vi mode, custom functions
    │   ├── bat.nix                 # Syntax-highlighted cat
    │   ├── btop.nix                # System monitor
    │   ├── carapace.nix            # Multi-shell completions
    │   ├── color-profiles.nix      # GNOME ICC profile deployment
    │   ├── fastfetch.nix           # System info display
    │   ├── git.nix                 # Git config + aliases
    │   ├── helix.nix               # Helix editor config
    │   ├── isle.nix                # Isle GNOME extension + daemon
    │   ├── kitty.nix               # Terminal emulator (Catppuccin themes)
    │   ├── nixdatifier.nix         # NixOS desktop widget
    │   ├── starship.nix            # Shell prompt
    │   ├── tailspin.nix            # Log highlighter
    │   └── zellij.nix              # Terminal multiplexer (KDL)
    └── gnome/                      # dconf modules (nix-my-gnome generated)
        ├── accessibility.nix
        ├── app-folders.nix
        ├── default.nix
        ├── evolution.nix
        ├── gtk.nix
        ├── input-devices.nix
        ├── media.nix
        ├── misc-apps.nix
        ├── misc.nix
        ├── mutter.nix
        ├── nautilus.nix
        ├── notifications.nix
        ├── settings-daemon.nix
        ├── shell-extensions.nix
        ├── shell.nix
        ├── virt-manager.nix
        └── window-manager.nix
```

---

## Installing from NixOS Minimal ISO (Blank SSD)

### 1. Boot the installer

```bash
# Set a password for SSH access
passwd

# Identify your target disk
lsblk
```

### 2. Partition and format with Disko

Each host has a `disko-config.nix`. Edit the `device` line to match your real disk:

```bash
nano hosts/titan/disko-config.nix
# Change: device = "/dev/nvme0n1";
```

Uncomment the disko imports in the host's `default.nix`:

```bash
nano hosts/titan/default.nix
# Uncomment these two lines:
# inputs.disko.nixosModules.default
# ./disko-config.nix
```

Run disko (from the installer):

```bash
sudo nix --experimental-features "nix-command flakes" run \
  github:nix-community/disko -- \
  --mode destroy,format,mount ./hosts/titan/disko-config.nix
```

> ⚠️ **This erases the entire target disk.**

### 3. Generate hardware config

```bash
sudo nixos-generate-config --no-filesystems --root /mnt
```

### 4. Copy configuration and install

```bash
sudo mkdir -p /mnt/etc/nixos
sudo cp -r ~/.config/nixos/* /mnt/etc/nixos/
sudo cp /mnt/etc/nixos/hardware-configuration.nix /mnt/etc/nixos/hosts/titan/
sudo nixos-install --flake /mnt/etc/nixos#titan
```

### 5. Set password and reboot

```bash
sudo nixos-enter --root /mnt
passwd stefan-hacks
exit
reboot
```

### 6. Post-install

After first boot, re-comment the disko lines in `hosts/titan/default.nix`. From now on:

```bash
cd ~/.config/nixos
sudo nixos-rebuild switch --flake .#titan
```

---

## Using This Repo in an Existing Flake + Home Manager Setup

You don't have to adopt the whole repo. Import only the pieces you need.

### Option A: Import system modules into your own flake

In your `flake.nix`:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  inputs.home-manager = {
    url = "github:nix-community/home-manager/release-26.11";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ... }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.stefan-hacks = {
              imports = [
                ./user-level/home-manager/stefan-hacks/base.nix
              ];
            };
          }
          # Pick and choose system modules:
          ./system-level/boot.nix
          ./system-level/networking.nix
          ./system-level/audio.nix
          ./system-level/locale.nix
          # ...etc
        ];
      };
    };
}
```

### Option B: Import only Home Manager user config

If you already have a working NixOS system and just want the user dotfiles:

```nix
# In your existing home-manager configuration
{
  imports = [
    # Pick individual modules:
    ./nixos-repo/user-level/home-manager/stefan-hacks/programs/bash.nix
    ./nixos-repo/user-level/home-manager/stefan-hacks/programs/aliases.nix
    ./nixos-repo/user-level/home-manager/stefan-hacks/programs/kitty.nix
    ./nixos-repo/user-level/home-manager/stefan-hacks/programs/starship.nix
    # ...etc
  ];
}
```

> **Note:** `aliases.nix` depends on `lib` (for `lib.genAttrs` and `lib.foldl'`). `bash.nix` depends on `pkgs` (for zoxide, blesh). Ensure your HM config provides these.

### Option C: Add as a flake input

```nix
{
  inputs.stefan-nixos = {
    url = "github:stefan-hacks/nixos-config"; # or path:/home/.../.config/nixos
    flake = false;
  };

  outputs = { self, nixpkgs, home-manager, stefan-nixos, ... }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.stefan-hacks = {
              imports = [ (stefan-nixos + "/user-level/home-manager/stefan-hacks/base.nix") ];
            };
          }
          (stefan-nixos + "/system-level/boot.nix")
          (stefan-nixos + "/system-level/networking.nix")
          # ...etc
        ];
      };
    };
}
```

---

## Module Reference

### System-level modules

| Module | What it does |
|---|---|
| `audio.nix` | PipeWire (pulse, alsa, jack) |
| `bluetooth.nix` | BlueZ + USB autosuspend fix for IMC 13d3:3621 |
| `boot.nix` | systemd-boot, kernel params, initrd |
| `color-output.nix` | Context-aware terminal colorization (grc, bat, delta, ccze, glow, fx, tailspin, hexyl) |
| `desktop.nix` | GNOME DE + extensions |
| `fail2ban.nix` | SSH brute-force protection |
| `firewall.nix` | nftables rules (specific ports, no wide ranges) |
| `flatpak.nix` | Declarative flatpak apps |
| `fwupd.nix` | Firmware update daemon (fwupdmgr) |
| `grc.nix` | Generic Colouriser aliases for 80+ system commands |
| `hardening.nix` | Security hardening (OpenSSH key-only, audit, nscd sandbox) |
| `kanata.nix` | Keyboard remapping (KDL config) |
| `locale.nix` | Timezone, locale, keymap |
| `logging.nix` | Journald settings |
| `maintenance.nix` | Flake-based auto-upgrade, GC |
| `networking.nix` | NetworkManager + Mullvad VPN (daemon + GUI) + systemd ordering fixes |
| `nix-settings.nix` | Nix daemon config, flakes, registry pinning, nixPath |
| `nvf.nix` | Declarative Neovim (LSP, DAP, treesitter) |
| `packages.nix` | System-wide packages + nix tooling |
| `podman.nix` | Declarative OCI containers (Debian @ :2222, Rocky @ :2223). Podman 6+ DNS explicitly enabled. |
| `power.nix` | Laptop power management: thermald, fstrim, tmp.cleanOnBoot (ghost only) |
| `printing.nix` | CUPS |
| `programs.nix` | fzf, mtr, gnupg agent |
| `sensors.nix` | OpenRGB + OpenTabletDriver |
| `theming.nix` | GDM login wallpaper (gnome-shell SCSS overlay) |
| `virtualization.nix` | QEMU/KVM, virt-manager |

### User-level programs

| Module | What it does |
|---|---|
| `aliases.nix` | All bash aliases (shell, bat, eza, git, nix, systemd, network, infra) |
| `bash.nix` | ble.sh, vi mode, custom functions, init order |
| `atuin.nix` | Shell history sync |
| `bat.nix` | Syntax highlighting (`Catppuccin Mocha`) |
| `btop.nix` | System monitor |
| `carapace.nix` | Multi-shell completions |
| `color-profiles.nix` | GNOME ICC color profile deployment (per-host) |
| `fastfetch.nix` | System info (Catppuccin-Mocha palette) |
| `git.nix` | Git config + aliases |
| `helix.nix` | Helix editor config |
| `isle.nix` | Isle GNOME extension + daemon |
| `kitty.nix` | Terminal emulator (Catppuccin themes) |
| `nixdatifier.nix` | NixOS desktop widget |
| `starship.nix` | Shell prompt (Catppuccin-Mocha palette) |
| `tailspin.nix` | Log highlighter with theme support |
| `zellij.nix` | Terminal multiplexer (KDL config) |

---

## Shell Stack

All shell tools are installed via Home Manager (not system-level) to control init order relative to ble.sh:

| Tool | Role | Integration |
|------|------|-------------|
| **ble.sh** | Bash line editor + vi mode | Sourced in `bashrcExtra`. `unset -f read` removes its read wrapper to prevent conflicts with carapace/fzf. |
| **zoxide** | Smart cd | `zoxide init bash` in initExtra (order 1950) |
| **atuin** | Shell history | `atuin init bash` AFTER `ble-attach` (order 2100). `ATUIN_CONFIG_DIR` exported for non-login shells. |
| **carapace** | Arg completion | `carapace _carapace bash` in initExtra |
| **starship** | Prompt | `starship init bash` in initExtra, guarded by `TERM != "dumb"` |
| **fzf** | Fuzzy finder | `fzf --bash` in initExtra |

> **Why HM, not system?** System-level packages insert init snippets into `/etc/bashrc` in unpredictable order. HM gives explicit control via `bashrcExtra` → `initExtra` with `lib.mkOrder`.

---

## Key Design Decisions

| Decision | Rationale |
|---|---|
| **Explicit per-host imports + shared desktop profile** | `lib/profiles/desktop.nix` bundles common desktop modules; hosts add extras. No hidden aggregators. Troubleshooting is comment-out-and-rebuild. |
| **Single-purpose modules** | A module named `audio.nix` only touches audio. No kitchen-sink files. |
| **Flakes** | Reproducible inputs with lockfile. All hosts share one `flake.nix`. |
| **Home Manager** | Declarative per-user config. Clean separation from system modules. Per-host entry points under `hosts/<host>.nix`. |
| **Stable-first** | `nixpkgs` and `home-manager` track 26.11. GUI apps needing newer versions use flatpak. |
| **nvf (not LazyVim)** | Declarative Neovim with native Nix LSP/treesitter. No runtime Mason downloads. |
| **ble.sh + `unset -f read`** | ble.sh provides vi mode and syntax highlighting, but its `read` wrapper breaks carapace/fzf. Removing the wrapper fixes this. |
| **All shell tools in HM** | atuin, zoxide, carapace, starship, blesh are all user-level to avoid init-order conflicts. |
| **nix-my-gnome for dconf** | GNOME settings are generated from a live dconf dump, not hand-edited. Reproducible and version-controlled. |
| **KDL for complex configs** | Zellij and Kanata use raw KDL instead of Nix attrset serialization for readability. |
| **Auto-upgrade disabled** | `system.autoUpgrade` is intentionally disabled. Upgrades are manual via `nh os switch` or `nixos-rebuild switch`. |
| **Registry pinning** | `nix.registry.nixpkgs.flake = inputs.nixpkgs` pins `nix run nixpkgs#foo` to the exact locked nixpkgs. |
| **Declarative containers** | Podman containers (Debian, Rocky Linux) declared in Nix for reproducible local dev environments. |
| **ICC profiles in repo** | GNOME color calibrations stored per-host under `assets/icc/<host>/` and linked via Home Manager. |

---

## Flake Inputs

| Input | URL | Purpose |
|---|---|---|
| `nixpkgs` | `github:NixOS/nixpkgs/nixos-26.11` | Primary package set |
| `home-manager` | `github:nix-community/home-manager/release-26.11` | Per-user dotfiles |
| `treefmt-nix` | `github:numtide/treefmt-nix` | Tree-wide formatter (alejandra, deadnix) |
| `nvf` | `github:NotAShelf/nvf` | Declarative Neovim |
| `nixdatifier` | `github:Muddyblack/nixdatifier` | NixOS desktop widget |
| `nix-graph` | `github:AlexAntonik/nix-graph` | Interactive dependency graph TUI |
| `nix-flatpak` | `github:gmodena/nix-flatpak/latest` | Declarative system-wide flatpaks |
| `vellum` | `github:blackhat-7/vellum.nvim` | Extra nvim plugin (non-flake) |
| `kitty-scrollback` | `github:mikesmithgh/kitty-scrollback.nvim/v8.0.0` | Kitty scrollback plugin (non-flake) |
| `pure-vim` | `github:stefan-hacks/pure-vim` | Declarative Vim configuration |
| `por-cli` | `github:stefan-hacks/por-cli` | Terminal video search & playback |
| `isle` | `github:zickrian/isle/v1.8.4` | GNOME extension + daemon (non-flake) |
| `disko` | `github:nix-community/disko` | Declarative disk partitioning (install-only) |

> **Deduplication:** All inputs that depend on `nixpkgs` or `home-manager` use `inputs.<name>.follows = "nixpkgs"` / `follows = "home-manager"` so the lock file contains a single copy of each.

---

## Host Reference

| Host | Hardware | Desktop? | Explicit imports | Notes |
|---|---|---|---|---|
|| **ghost** | HP EliteBook 840 G8 (Intel Tiger Lake i5) / *future: HP EliteBook 845 G8 (AMD Ryzen 7 PRO 5850U)*, LUKS encrypted root | Yes | Desktop profile + `power.nix` | Plymouth graphical LUKS unlock. zramSwap, fstrim. ICC color profiles in `assets/icc/ghost/`. Intel → AMD migration notes in host files. |
| **titan** | AZW SER mini-PC, AMD GPU, LUKS encrypted root | Yes | Desktop profile + `sensors.nix` | Separate LUKS UUID from ghost. k10temp only (no it87 fan sensor — EC limitation). |
| **minimal** | Generic | No | Core subset only | No GPU drivers, no desktop, no Plymouth, no audio. |
| **server** | Headless | No | Core subset only | No desktop, minimal packages, no graphical boot. |

---

## Terminal Colorization

All terminal output is colorized with **context-aware** tools (not generic rainbow prettifiers). Each tool understands the syntax or semantics of what it colors:

### grc — System Command Output

Regex-based colorization for **80+ commands** (every command with a `conf.*` file in the grc package). Examples:

```bash
df -h                    # disk usage with colored thresholds
du -sh *                 # directory sizes colorized
ip addr                  # network interfaces with colored IPs
ping 8.8.8.8             # latency colorized
ps aux                   # processes with colored CPU/memory
journalctl -u sshd       # logs with colored severity levels
systemctl status sshd    # service status with colored states
iptables -L              # firewall rules colorized
netstat -tlnp            # ports with colored states
ss -tlnp                 # sockets with colored states
traceroute google.com    # hop colors by latency
mount                    # mount points colorized
gcc main.c               # compiler errors in red, warnings in yellow
make                     # build output colorized
lsmod                    # kernel modules colorized
env                      # environment variables colorized
sysctl -a                # kernel parameters colorized
iostat 1 5               # I/O stats colorized
vmstat 1 5               # memory stats colorized

# Additional commands covered:
ant, blkid, configure, curl, cvs, diff, dig, dnf, fdisk, findmnt
free, getfacl, getsebool, head, id, ifconfig, iwconfig, jobs, kubectl
last, ldap, lsof, lspci, lsblk, mtr, nmap, php, sensors, sql
stat, tail, tcpdump, tune2fs, ulimit, uptime, wdiff, whois, yaml
# + all docker subcommands (dockerps, dockerimages, dockerinfo, etc.)
```

### bat + bat-extras — File Viewing & Search

Syntax-highlighting for any source file, with Catppuccin-Mocha theme:

```bash
bat script.py            # Python syntax highlighting
bat --diff file1 file2   # Diff with syntax highlighting
man ssh                  # Man pages with syntax highlighting (batman)
g docker                 # Help output colorized (bathelp)
grep -r TODO src/        # Grep with syntax highlighting (batgrep)
diff -u a.txt b.txt      # Diff with syntax highlighting (batdiff)
watch -n1 'cat log'      # Auto-refresh with highlighting (batwatch)
```

### delta — Git Diffs

Syntax-aware diff pager with side-by-side support:

```bash
git diff                 # colored by filetype, line numbers, decorations
git log -p               # patch view with syntax highlighting
git show HEAD            # commit diff with highlighting
git diff --staged        # staged changes with color
git merge conflict       # diff3 conflict style with highlighting
```

### ccze — Log Files

Colorizes log files by severity (ERROR red, WARN yellow, INFO green):

```bash
logs                     # alias: ccze -A (generic log colorizer)
syslog                   # system logs via ccze
dmesg                    # kernel ring buffer colorized
cat /var/log/nginx/*.log | ccze -A
journalctl --no-pager | ccze -A
```

### glow — Markdown

Renders markdown files in the terminal:

```bash
md README.md             # alias for glow README.md
md                       # interactive markdown browser
```

### fx — JSON

Interactive JSON viewer with color and tree navigation:

```bash
cat data.json | fx       # interactive tree with colors
curl -s api.github.com/users/octocat | fx
```

### source-highlight — Source Code Cat

Syntax-highlighting cat replacement for any source file:

```bash
ccat script.py           # Python with syntax highlighting
ccat main.c              # C with syntax highlighting
ccat config.yaml         # YAML with syntax highlighting
```

### hexyl — Binary Inspection

Colorized hex viewer for binary files:

```bash
hex /bin/ls              # colorized hex dump
hex firmware.bin         # binary inspection with color
```

### tailspin — Log Highlighter

Theme-aware log highlighter (configured with a `theme.toml`):

```bash
tail -f /var/log/syslog | tailspin    # themed log streaming
```

### Environment Variables

Color is forced in these tools via environment variables:

| Variable | Tool |
|---|---|
| `GCC_COLORS` | GCC/Clang compiler diagnostics |
| `CARGO_TERM_COLOR` | Rust/cargo |
| `NPM_CONFIG_COLOR` | npm |
| `MAKE_TERMOUT` | GNU make |
| `SYSTEMD_COLORS` | systemd status output |
| `GREP_COLORS` | grep match highlighting |

---

## Code Quality

Quality checks run automatically on `nix flake check`. A development shell with all tools is available via `nix develop`.

| Tool | Purpose | Run |
|---|---|---|
| `deadnix` | Scan `.nix` files for unused bindings (dead code) | `deadnix .` |
| `statix` | Lint Nix code — repeated keys, empty patterns, etc. | `statix check` |
| `treefmt-nix` | Auto-format with `alejandra` + `deadnix` | `nix fmt` |

All three are configured in `flake.nix` and run as part of the flake `checks` output. The formatter also normalizes `{ ... }:` → `_:` syntax before running treefmt.

---

## Tooling in `packages.nix`

- `nh` — NixOS helper
- `nix-index` + `nix-locate` — Find which package owns a file
- `nix-tree` — Interactive dependency browser
- `nix-graph` — TUI dependency graph viewer
- `nix-diff` — Derivation diff without building
- `nix-du` — Accurate store disk usage
- `deadnix` — Dead code finder
- `statix` — Linter with `--fix`
- `alejandra` — Formatter (via treefmt)
- `comma` — Run packages without installing: `, cowsay hello`

---

## Firmware Updates (fwupd)

The `fwupd` service is enabled on all hosts for firmware updates via `fwupdmgr`:

```bash
# Check for available firmware updates
fwupdmgr get-updates

# Install updates
fwupdmgr update

# Show device firmware status
fwupdmgr get-devices
```

The `fwupd-refresh` timer runs periodically in the background to download the latest firmware metadata from the [Linux Vendor Firmware Service (LVFS)](https://fwupd.org).

To disable automatic background refreshes:

```nix
# In your host configuration
systemd.timers.fwupd-refresh.enable = false;
```

---

## Known Issues & Workarounds

| Issue | Workaround | File |
|---|---|---|
| systemd 262 cyclic transaction with NetworkManager | `NetworkManager-wait-online` disabled | `system-level/networking.nix` |
| GHC 9.12 breaks `language-docker` → `hadolint` | `docker.enable = false` in nvf | `system-level/nvf.nix` |
| NixOS 26.11 removes scripted stage 1 | `boot.initrd.verbose` removed | `system-level/boot.nix` |
| Mullvad GUI package split from daemon (26.11) | Use `services.mullvad-vpn.gui.enable` | `system-level/networking.nix` |
| Podman 6 drops iptables for nftables (26.11) | `virtualisation.podman.dns.enable = true` | `system-level/podman.nix` |

---

## License

MIT
