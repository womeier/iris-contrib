{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.11";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{
      flake-parts,
      self,
      nixpkgs,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];

      flake = {
        overlays.default = import ./nix/pkgs;
      };

      perSystem =
        { pkgs, system, ... }:
        rec {
          _module.args.pkgs = import nixpkgs {
            inherit system;
            overlays = [ self.overlays.default ];
          };

          packages.default = pkgs.rocqPackages.iris-contrib;

          checks = import ./nix/matrix.nix {
            inherit pkgs;
          };

          formatter = pkgs.nixfmt-tree;
        };
    };
}
