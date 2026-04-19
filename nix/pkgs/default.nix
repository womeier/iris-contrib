{ pkgs, ... }:

with pkgs.lib;
makeScope pkgs.newScope (self: {
  inherit (pkgs) rocqPackages;
  inherit (pkgs.rocqPackages) mkRocqDerivation stdlib;

  stdpp = self.callPackage ./stdpp.nix { };
  iris = self.callPackage ./iris.nix { };

  lifetime-logic = self.callPackage ./lifetime-logic.nix { };
  lambda-rust = self.callPackage ./lambda-rust.nix { };

  iris-contrib =
    let
      stdpp = useRocqMaster self.stdpp (readFile ./upstream-pins/stdpp);
      iris = useRocqMaster (self.iris.override {
        inherit stdpp;
      }) (readFile ./upstream-pins/iris);
    in
    self.callPackage ./iris-contrib.nix { inherit iris; };
})
