{ pkgs, ... }:

with pkgs.lib;
makeScope pkgs.newScope (self: {
  inherit (pkgs) rocqPackages;
  inherit (pkgs.rocqPackages) mkRocqDerivation;

  stdpp = self.callPackage ./stdpp.nix { };
  iris = self.callPackage ./iris.nix { };

  iris-contrib =
    let
      stdpp = useRocqMaster self.stdpp "sha256-FHKEjKVvH8OVXfwr6XAYjW1knGhW99/QOGdspZmwuCc=";
      iris = useRocqMaster (self.iris.override {
        inherit stdpp;
      }) "sha256-YA7Y5xeoQFqwGGkA0/Dh2TZQpdd2GdCr43fkajg79iU=";
    in
    self.callPackage ./iris-contrib.nix { inherit iris; };
})
