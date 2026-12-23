{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    hyperbolic.url = "git+https://codeberg.org/HeartBlin/Hyperbolic.git";
  };

  outputs = inputs: {
    devShells = inputs.nixpkgs.lib.genAttrs [ "x86_64-linux" ] (
      system: let
        pkgs = inputs.nixpkgs.legacyPackages.${system};
      in {
        default = pkgs.mkShellNoCC {
          nativeBuildInputs = with pkgs; [
            inputs.hyperbolic.packages.${system}.alejandra-custom
            nixd
            deadnix
            statix
          ];
        };
      }
    );
  };
}
