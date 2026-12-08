{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "darwan-sddm-orbital";
  version = "0.6.2";

  src = fetchFromGitHub {
    owner = "mah3uz";
    repo = "darwan";
    tag = "v${finalAttrs.version}";
    hash = "sha256-uGO6W8d+t8K++1/LPwmPqaXDM1k9SRuPm74ZhK1vNsc=";
  };

  installPhase = ''
    runHook preInstall

    install -d "$out/share/sddm/themes"
    cp -r themes/clockwork/orbital "$out/share/sddm/themes/orbital"

    runHook postInstall
  '';

  meta = {
    description = "Clockwork Orbital SDDM theme from Darwan";
    homepage = "https://darwan.dev/themes/clockwork/orbital";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.all;
  };
})
