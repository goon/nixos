{
  lib,
  stdenv,
  fetchurl,
  brotli,
  makeWrapper,
  alsa-lib,
  at-spi2-core,
  cairo,
  cups,
  dbus,
  expat,
  glib,
  gtk3,
  libglvnd,
  libpulseaudio,
  libva,
  libx11,
  libxcb,
  libxcomposite,
  libxcursor,
  libxdamage,
  libxext,
  libxfixes,
  libxkbcommon,
  libxrandr,
  mesa,
  nspr,
  nss,
  pango,
  pciutils,
  systemd,
  vulkan-loader,
  wayland,
}:
let
  version = "0.1.0.2498";
  loaderVersion = "2026.12.07.1821-8cc24e8";

  runtimeLibs = [
    alsa-lib
    at-spi2-core
    cairo
    cups
    dbus
    expat
    glib
    gtk3
    libglvnd
    libpulseaudio
    libva
    libx11
    libxcb
    libxcomposite
    libxcursor
    libxdamage
    libxext
    libxfixes
    libxkbcommon
    libxrandr
    mesa
    nspr
    nss
    pango
    pciutils
    systemd
    vulkan-loader
    wayland
  ];
in
stdenv.mkDerivation {
  pname = "discord-phoenix";
  inherit version;

  src = fetchurl {
    name = "discord-phoenix-${version}.distro";
    url = "https://development.dl2.discordapp.net/distro/phoenix/development/linux/x64/2.0.1/full.distro";
    hash = "sha256-HBLOjhvHxbapC8wt4s+F9R3gOUfHZTjxF+Q3zo+lI9c=";
  };

  sunbird = fetchurl {
    name = "libphoenix-${loaderVersion}.so";
    url = "https://assets.sunbird.tools/plugins/libphoenix-linux-x86_64.so";
    hash = "sha256-hfap/6JqUrynlUGTuF1T8G3JWeLfM23AZhaIHlByaz8=";
  };

  nativeBuildInputs = [
    brotli
    makeWrapper
  ];

  dontConfigure = true;
  dontStrip = true;

  unpackPhase = ''
    runHook preUnpack
    brotli -dc "$src" | tar -x --strip-components=1 files
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    install -d "$out/libexec/discord-phoenix" "$out/bin" "$out/lib"
    cp -r bin lib share "$out/libexec/discord-phoenix/"
    ln -s "$out/libexec/discord-phoenix/share" "$out/share"
    install -Dm755 "$sunbird" "$out/lib/libphoenix.so"
    runHook postInstall
  '';

  postFixup = ''
    makeWrapper "$out/libexec/discord-phoenix/bin/discord-phoenix" "$out/bin/discord-phoenix" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
      --prefix LD_PRELOAD : "$out/lib/libphoenix.so" \
      --prefix LD_PRELOAD : "${wayland}/lib/libwayland-client.so.0"
  '';

  meta = {
    description = "Native Rust Discord client (alpha) with the Sunbird plugin runtime";
    homepage = "https://sunbird.tools/";
    license = [
      lib.licenses.unfree
      lib.licenses.eupl12
    ];
    mainProgram = "discord-phoenix";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
