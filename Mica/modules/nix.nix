{ inputs, lib, pkgs, ... }:

{
  environment.systemPackages = [ pkgs.dix pkgs.nh ];
  documentation = {
    enable = false;
    doc.enable = false;
    dev.enable = false;
    info.enable = false;
    man.enable = false;
    nixos.enable = false;
  };

  nixpkgs.config = {
    allowAliases = false;
    allowBroken = false;
    allowUnsupportedSystem = false;
  };

  nix = {
    package = pkgs.nixVersions.latest;
    channel.enable = false;
    nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") inputs;
    registry = lib.mapAttrs (_: flake: { inherit flake; }) inputs;
    settings = {
      flake-registry = "";
      auto-optimise-store = true;
      allow-import-from-derivation = false;
      accept-flake-config = false;
      auto-allocate-uids = true;
      builders-use-substitutes = true;
      max-jobs = "auto";
      cores = 0;
      sandbox = true;
      sandbox-fallback = false;
      use-xdg-base-directories = true;
      warn-dirty = false;
      use-cgroups = true;
      experimental-features = [
        "flakes"
        "nix-command"
        "cgroups"
        "git-hashing"
        "auto-allocate-uids"
        "pipe-operators"
      ];
    };
  };
}
