{
  lib,
  pkgs,
}:
let
  version = "0.23.1.1";

  mergePrefs = pkgs.writeShellScript "helium-merge-prefs" ''
    dir=$HOME/.config/net.imput.helium
    lock=$dir/SingletonLock
    if [ -L "$lock" ]; then
      target=$(readlink "$lock")
      pid=''${target##*-}
      case "$pid" in
        *[!0-9]*|"") ;;
        *) kill -0 "$pid" 2>/dev/null && exit 0 ;;
      esac
    fi
    jq=${lib.getExe pkgs.jq}
    merge() {
      file=$1
      filter=$2
      [ -f "$file" ] || return 0
      tmp=$(mktemp "$(dirname "$file")/.helium-prefs.XXXXXX") || return 0
      if "$jq" "$filter" "$file" > "$tmp" 2>/dev/null; then
        chmod 644 "$tmp"
        mv "$tmp" "$file"
      else
        rm -f "$tmp"
      fi
    }
    merge "$dir/Default/Preferences" '.helium.browser.layout = 3 | .helium.browser.new_tab_next_to_active = true'
    merge "$dir/Local State" '.helium.browser.ui_density = 1'
  '';
in
pkgs.stdenv.mkDerivation {
  pname = "helium";
  inherit version;

  src = pkgs.fetchurl {
    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64_linux.tar.xz";
    hash = "sha256-LCA5bPq+nVVFA/bHVLfWRuAV2fJgeAsJVl79h2xsV50=";
  };

  nativeBuildInputs = with pkgs; [
    autoPatchelfHook
    copyDesktopItems
    makeWrapper
  ];

  buildInputs = with pkgs; [
    alsa-lib
    at-spi2-atk
    at-spi2-core
    atk
    cairo
    cups
    dbus
    expat
    fontconfig
    freetype
    gdk-pixbuf
    glib
    gtk3
    kdePackages.qtbase
    libGL
    libdrm
    libgbm
    libpulseaudio
    libuuid
    libx11
    libxcb
    libxcomposite
    libxcursor
    libxdamage
    libxext
    libxfixes
    libxi
    libxkbcommon
    libxrandr
    libxrender
    libxscrnsaver
    libxshmfence
    libxtst
    mesa
    nspr
    nss
    pango
    pipewire
    systemd
    vulkan-loader
    wayland
  ];

  autoPatchelfIgnoreMissingDeps = [
    "libQt6Core.so.6"
    "libQt6Gui.so.6"
    "libQt6Widgets.so.6"
    "libQt5Core.so.5"
    "libQt5Gui.so.5"
    "libQt5Widgets.so.5"
  ];

  dontWrapQtApps = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/opt/helium
    cp -r * $out/opt/helium

    makeWrapper $out/opt/helium/helium $out/bin/helium \
      --prefix LD_LIBRARY_PATH : "${
        lib.makeLibraryPath (
          with pkgs;
          [
            libGL
            libvdpau
            libva
            pipewire
            alsa-lib
            libpulseaudio
          ]
        )
      }" \
      --prefix QT_PLUGIN_PATH : "${pkgs.kdePackages.qtbase}/${pkgs.kdePackages.qtbase.qtPluginPrefix}" \
      --add-flags "--ozone-platform-hint=auto" \
      --add-flags "--enable-features=WaylandWindowDecorations,HeliumMiddleClickAutoscroll,AcceleratedVideoDecodeLinuxGL" \
      --run "${mergePrefs}"

    mkdir -p $out/share/icons/hicolor/256x256/apps
    cp $out/opt/helium/product_logo_256.png $out/share/icons/hicolor/256x256/apps/helium.png

    runHook postInstall
  '';

  desktopItems = [
    (pkgs.makeDesktopItem {
      name = "helium";
      exec = "helium %U";
      icon = "helium";
      desktopName = "Helium";
      genericName = "Web Browser";
      comment = "Private, fast, and honest web browser";
      categories = [
        "Network"
        "WebBrowser"
      ];
      terminal = false;
      mimeTypes = [
        "text/html"
        "text/xml"
        "application/xhtml+xml"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
      ];
    })
  ];

  meta = {
    description = "Private, fast, and honest web browser";
    homepage = "https://helium.computer/";
    license = lib.licenses.gpl3Only;
    mainProgram = "helium";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = lib.sourceTypes.binaryNativeCode;
  };
}
