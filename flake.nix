{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.11";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];

      perSystem =
        { pkgs, ... }:
        {
          packages = builtins.removeAttrs (import ./nix/pkgs { inherit pkgs; }) [
            "callPackage"
            "mkRocqDerivation"
            "newScope"
            "overrideScope"
            "rocqPackages"
            "packages"
          ];

          formatter = pkgs.nixfmt-tree;
        };
    };
}
