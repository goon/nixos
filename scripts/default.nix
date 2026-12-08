{
  config,
  lib,
  pkgs,
  repo,
  ...
}:
let
  scriptDir = ./.;

  goon = pkgs.runCommand "goon" { } ''
    mkdir -p $out/bin
    if [ -d ${scriptDir} ]; then
      shopt -s dotglob
      for file in ${scriptDir}/*; do
        if [ "$(basename "$file")" != ".keep" ] && [ "$(basename "$file")" != "default.nix" ]; then
          cp -r "$file" $out/bin/
        fi
      done

      if [ -n "$(ls -A $out/bin 2>/dev/null)" ]; then
        chmod +x $out/bin/*
      fi
    fi
    echo ${repo} > $out/goon.repo
  '';
in
lib.module config "scripts" true {
  homeManager = _: {
    home.packages = [
      goon
      pkgs.jq
    ];
  };
}
