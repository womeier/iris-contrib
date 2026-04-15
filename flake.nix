{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.11";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, nixpkgs, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];

      perSystem =
        { pkgs, system, ... }:
        rec {
          _module.args.pkgs = import nixpkgs {
            inherit system;
            overlays = [ (import ./nix) ];
          };

          packages = pkgs.lib.removeScopeAttrs (import ./nix/pkgs { inherit pkgs; }) // {
            default = packages.iris-contrib;
          };

          checks = pkgs.lib.attrsets.mapAttrs (_: pkg: pkg.override {
            rocqPackages = pkgs.rocqPackages.overrideScope(_: _: {
              rocq-core = pkgs.rocq-core_9_1;
            });
          }) packages;

          formatter = pkgs.nixfmt-tree;
        };
    };
}
