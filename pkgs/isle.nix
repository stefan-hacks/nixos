{
  lib,
  rustPlatform,
  src,
  version,
  pkg-config,
  cmake,
  ninja,
  perl,
  glib,
  gtk4,
  libadwaita,
  wrapGAppsHook4,
  makeWrapper,
  vulkan-headers,
  vulkan-loader,
  shaderc,
  rustPlatform,
  curl,
  coreutils,
  gnugrep,
  gnused,
  findutils,
}:

rustPlatform.buildRustPackage {
  pname = "isle";
  inherit version src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
  };

  # Only build the three binary crates from the workspace.
  cargoBuildFlags = [
    "-p" "isle-daemon"
    "-p" "isle-shelf"
    "-p" "isle-whisper"
  ];
  doCheck = false;

  nativeBuildInputs = [
    pkg-config
    cmake
    ninja
    perl
    shaderc
    glib # glib-compile-schemas
    makeWrapper
    wrapGAppsHook4
    rustPlatform.bindgenHook # sets LIBCLANG_PATH for whisper-rs bindgen
  ];

  buildInputs = [
    gtk4
    libadwaita
    vulkan-headers
    vulkan-loader
  ];

  # cmake is only used by whisper.cpp's build script inside whisper-rs-sys;
  # don't let it configure the top-level project.
  dontUseCmakeConfigure = true;

  # Wrap only isle-shelf (GTK); isled/isle-whisper stay plain.
  dontWrapGApps = true;

  # aws-lc-sys needs to build from source in the Nix sandbox;
  # export these after preBuild so buildRustPackage hooks don't override them.
  preBuild = ''
    export AWS_LC_SYS_USE_SYSTEM=0
    export AWS_LC_SYS_CMAKE_BUILDER=1
  '';

  postInstall = ''
    uuid=isle@zickrian.github.io
    ext=$out/share/gnome-shell/extensions/$uuid

    # GNOME Shell extension (+ compiled settings schema)
    mkdir -p "$ext"
    cp -r gnome-extension/. "$ext"/
    glib-compile-schemas "$ext/schemas"

    # Helper scripts install.sh puts in ~/.local/bin
    install -Dm755 scripts/setup-voice.sh    $out/bin/isle-setup-voice
    install -Dm755 scripts/isle-charge-limit $out/bin/isle-charge-limit

    # D-Bus activation + systemd user unit: @BINDIR@ -> $out/bin
    for f in io.github.zickrian.isle.Daemon.service \
             io.github.zickrian.isle.ShelfWindow.service; do
      substitute data/$f $out/share/dbus-1/services/$f \
        --subst-var-by BINDIR "$out/bin"
    done
    substitute data/isled.service $out/lib/systemd/user/isled.service \
      --subst-var-by BINDIR "$out/bin"

    # Inter typeface the island is set in
    install -Dm644 data/fonts/InterVariable.ttf  $out/share/fonts/truetype/isle/InterVariable.ttf
    install -Dm644 data/fonts/Inter-LICENSE.txt  $out/share/fonts/truetype/isle/Inter-LICENSE.txt

    install -Dm644 README.md $out/share/doc/isle/README.md
  '';

  postFixup = ''
    wrapGApp $out/bin/isle-shelf
    wrapProgram $out/bin/isle-setup-voice \
      --prefix PATH : ${lib.makeBinPath [ curl coreutils gnugrep gnused findutils ]}
  '';

  meta = {
    description = "A notch-style island for the GNOME Shell top bar";
    homepage = "https://github.com/zickrian/isle";
    license = lib.licenses.gpl3Plus;
    platforms = [ "x86_64-linux" ];
    mainProgram = "isled";
  };
}
