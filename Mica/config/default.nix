{
  imports = [
    # Scoped
    ../modules/openssh

    # Loose
    ../modules/amd.nix
    ../modules/bootloader.nix
    ../modules/fs.nix
    ../modules/network.nix
    ../modules/nix.nix
    ../modules/run0.nix
    ../modules/shell.nix
  ];

  # User
  users.users = {
    root.hashedPassword = "!";
    heartblin = {
      isNormalUser = true;
      initialPassword = "changeme";
      extraGroups = [ "wheel" ];
    };
  };

  # Identity
  networking.hostName = "Mica";
  nixpkgs.hostPlatform = "x86_64-linux";
  system.stateVersion = "27.05";
}
