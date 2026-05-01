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
          packages =
            let
              packages' = (import ./nix/pkgs { inherit pkgs; }) // {
                default = packages.iris-contrib;
              };
            in
            removeAttrs packages' [
              "callPackage"
              "mkRocqDerivation"
              "newScope"
              "overrideScope"
              "packages"
              "rocqDefaultVersion"
              "rocqPackages"
              "rocqReleases"
            ];

          checks = import ./nix/matrix.nix { inherit packages pkgs; };

          formatter = pkgs.nixfmt-tree;
        };
    };
}
