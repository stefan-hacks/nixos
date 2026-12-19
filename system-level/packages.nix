# System-wide packages installed in the system profile.
# To find more packages and options: https://search.nixos.org/
{
  pkgs,
  inputs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    ###########################################################################
    # Core Utilities
    ###########################################################################
    bash
    coreutils
    findutils
    gnugrep
    gnused
    gawk
    util-linux
    man-pages
    man-pages-posix
    file
    which
    tree
    wget
    curl
    rsync
    unzip
    zip
    p7zip
    hw-probe
    less
    dysk
    alsa-tools
    gnome-firmware

    ###########################################################################
    # Shell Utilities
    ###########################################################################
    fzf
    termscp
    television
    direnv
    eza
    bat
    ripgrep
    fd
    zathura
    jq
    yq-go
    lolcat
    toolong
    lnav

    ###########################################################################
    # Build tools
    ###########################################################################
    gcc
    gnumake
    python3

    ###########################################################################
    # LSP Servers (declarative — Nix-managed, no Mason)
    ###########################################################################
    rust-analyzer
    nixd
    basedpyright
    bash-language-server
    yaml-language-server
    marksman
    taplo
    lua-language-server
    vscode-langservers-extracted
    clang-tools
    gopls
    ansible
    ansible-language-server

    ###########################################################################
    # Formatters
    ###########################################################################
    rustfmt
    shfmt
    ruff
    stylua
    black
    isort
    prettier
    gofumpt
    gotools

    ###########################################################################
    # Linters
    ###########################################################################
    cargo
    clippy
    shellcheck
    statix
    deadnix
    yamllint
    markdownlint-cli
    markdownlint-cli2
    ansible-lint

    ###########################################################################
    # Git
    ###########################################################################
    git
    gitleaks
    git-lfs
    delta
    lazygit
    git-filter-repo

    ###########################################################################
    # Networking
    ###########################################################################
    inetutils
    dnsutils
    nmap
    mtr
    traceroute
    tcpdump
    wireshark
    openssh
    lxqt.lxqt-openssh-askpass
    lazyssh
    socat
    netcat
    whois
    bind
    doggo
    ethtool
    iperf3
    mullvad

    ###########################################################################
    # Archives
    ###########################################################################
    xz
    gzip
    bzip2
    zstd
    lz4
    unrar
    rar
    ouch

    ###########################################################################
    # Monitoring / System Info
    ###########################################################################
    btop
    fastfetch
    cpufetch
    lsof
    pciutils
    usbutils
    lm_sensors
    libgtop
    smartmontools
    nvme-cli
    libva-utils
    libinput
    iotop
    iftop
    nethogs
    procps
    sysstat
    strace
    ltrace

    ###########################################################################
    # Nix Ecosystem
    ###########################################################################
    nh
    inputs.nix-graph.packages.${pkgs.stdenv.hostPlatform.system}.default
    nix-index
    nix-tree
    nix-du
    nix-diff
    nix-init
    nixos-generators
    nix-top
    cached-nix-shell
    comma
    nix-fast-build
    nix-update
    nil

    ###########################################################################
    # Hardware / Disk / Filesystem
    ###########################################################################
    # kanata  # DISABLED — commented out, preserved for reference
    parted
    gparted
    exfatprogs
    ntfs3g
    ddrescue
    ncdu
    duf

    ###########################################################################
    # Security
    ###########################################################################
    gnupg
    openssl
    age
    sops

    ###########################################################################
    # Text Processing / Data
    ###########################################################################
    miller
    csvkit
    jid
    fx
    jc
    yj
    glow
    gum
    hexyl
    hevi

    ###########################################################################
    # TUI / File Managers
    ###########################################################################
    yazi
    zellij

    ###########################################################################
    # Terminal Emulators
    ###########################################################################
    kitty

    ###########################################################################
    # Desktop / Browsers / Productivity
    # NOTE: Most GUI apps moved to flatpaks (system-level/flatpak.nix).
    ###########################################################################
    chromium
    gnome-tweaks
    gnome-themes-extra
    adw-gtk3

    ###########################################################################
    # Media
    # NOTE: Most GUI apps moved to flatpaks (system-level/flatpak.nix).
    # Kept: kew (TUI, not on Flathub), ffmpeg/cava/chafa/yt-dlp (CLI tools)
    ###########################################################################
    ffmpeg
    jellyfin-tui
    kew
    yt-dlp
    mpv
    cava
    chafa
    pomodoro

    ###########################################################################
    # System Tools / Misc
    ###########################################################################
    lazydocker
    terraform
    opentofu
    dog
    xh
    wtfis
    tokei
    asciinema
    cmatrix
    figlet
    imagemagick
    exiftool
    guvcview
    llama-cpp

    ###########################################################################
    # Virtualization
    ###########################################################################
    spice-gtk
    spice
    spice-vdagent
    dnsmasq
    bridge-utils

    ###########################################################################
    # GNOME / Desktop Integration Dependencies
    ###########################################################################
    # gjs — GNOME JavaScript engine used by some GNOME extensions.
    gjs
    # fontconfig — explicit package provides fc-list, fc-cache.
    fontconfig

    ###########################################################################
    # Fonts
    ###########################################################################
    nerd-fonts.jetbrains-mono
    nerd-fonts.hack
    nerd-fonts.symbols-only

    ###########################################################################
    # Clipboard
    ###########################################################################
    wl-clipboard

    ###########################################################################
    # Development / Misc Tools
    ###########################################################################
    amp
    bandwhich
    bacon
    netfetch
    tailspin
    wiper
    tealdeer

    ###########################################################################
    # Security / Network Scanning
    ###########################################################################
    netdiscover
    arp-scan
  ];
}
