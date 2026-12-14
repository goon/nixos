_final: prev: {
  harbor = prev.callPackage ./harbor.nix { };
  helium = prev.callPackage ./helium.nix { };
  jagex = prev.callPackage ./jagex.nix { };
  wfhelper = prev.callPackage ./wfhelper.nix { };
}
