{
  description = "Personal server";
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  };

  outputs = { self, ... } @ inputs: {
    nixosConfigurations.Mica = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs self; };
      modules = [ ./config ];
    };
  };
}
