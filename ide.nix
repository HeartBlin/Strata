let
  root = toString ./.;
  loadFlake = builtins.getAttr "getFlake" builtins; # https://github.com/nix-community/nixd/issues/762
  inherit ((loadFlake "git+file://${root}").inputs.nixpkgs) lib;

  hosts = builtins.attrNames (lib.filterAttrs
    (name: type: type == "directory" && builtins.pathExists (./. + "/${name}/flake.nix"))
    (builtins.readDir ./.));

  optionsOf = node:
    (loadFlake "git+file://${root}?dir=${node}")
    .nixosConfigurations.${node}.options;

  merge = lib.recursiveUpdateUntil (_: a: b: lib.isOption a || lib.isOption b);
in
  lib.foldl' merge { } (map optionsOf hosts)
