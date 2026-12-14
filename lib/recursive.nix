# Directory -> catalogue attrset mapping module basename -> translated module.
# Descends subdirectories (skipping core/), requires unique basenames.
dir:
let
  isNix =
    n:
    builtins.stringLength n > 4
    && builtins.substring (builtins.stringLength n - 4) 4 n == ".nix"
    && n != "default.nix"
    && n != "globals.nix";

  collect =
    path:
    let
      entries = builtins.readDir path;
      names = builtins.attrNames entries;
      files = map (n: path + "/${n}") (builtins.filter isNix names);
      subdirs = map (n: path + "/${n}") (
        builtins.filter (n: entries.${n} == "directory" && n != "core") names
      );
    in
    files ++ builtins.concatMap collect subdirs;

  paths = collect dir;
  base = p: builtins.baseNameOf (builtins.toString p);
  moduleName = p: builtins.substring 0 (builtins.stringLength (base p) - 4) (base p);
  names = map moduleName paths;
  dupes = builtins.filter (n: builtins.length (builtins.filter (m: m == n) names) > 1) names;

  translate =
    p:
    {
      config,
      globals,
      inputs,
      lib,
      modules,
      options,
      pkgs,
      repo,
      username,
      ...
    }:
    let
      f = import p {
        inherit
          config
          globals
          inputs
          lib
          modules
          options
          pkgs
          repo
          username
          ;
      };
    in
    {
      imports = [ (f.nixos or { }) ] ++ (f.requires or [ ]);
      home-manager.sharedModules = lib.optional (f ? homeManager) f.homeManager;
    };
in
if dupes != [ ] then
  throw "duplicate module name(s) in ${toString dir}: ${builtins.concatStringsSep ", " dupes}"
else
  builtins.listToAttrs (
    map (p: {
      name = moduleName p;
      value = translate p;
    }) paths
  )
