{ pkgs, ... }:

with pkgs.lib;
makeScope pkgs.newScope (self: {
  inherit (pkgs) rocqPackages;
  inherit (pkgs.rocqPackages) mkRocqDerivation stdlib;

  stdpp = self.callPackage ./stdpp.nix { };
  iris = self.callPackage ./iris.nix { };
  iris-contrib = self.callPackage ./iris-contrib.nix {
    iris = self.iris.override { version = "master"; };
  };

  lifetime-logic = self.callPackage ./lifetime-logic.nix {
    iris = self.iris.override { version = "master"; };
  };

  lambda-rust = self.callPackage ./lambda-rust.nix {
    iris = self.iris.override { version = "master"; };
  };
})
