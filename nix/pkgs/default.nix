{ pkgs, ... }:

pkgs.lib.makeScope pkgs.newScope (self: {
  rocqPackages = pkgs.rocqPackages.overrideScope (
    _: _: {
      rocq-core = pkgs.rocq-core_9_0;
    }
  );
  mkRocqDerivation = self.rocqPackages.mkRocqDerivation;

  stdpp = self.callPackage ./stdpp.nix { };
  iris = self.callPackage ./iris.nix { };

  iris-contrib =
    let
      overrideMaster =
        hash:
        self.rocqPackages.lib.overrideRocqDerivation {
          defaultVersion = "master";
          release."master".hash = hash;
        };
    in
    self.callPackage ./iris-contrib.nix {
      iris = overrideMaster "sha256-YA7Y5xeoQFqwGGkA0/Dh2TZQpdd2GdCr43fkajg79iU=" (
        self.iris.override {
          stdpp = overrideMaster "sha256-FHKEjKVvH8OVXfwr6XAYjW1knGhW99/QOGdspZmwuCc=" self.stdpp;
        }
      );
    };
})
