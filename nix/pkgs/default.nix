{ pkgs, ... }:

let
  rocqPackages = pkgs.rocqPackages.overrideScope (
    _: _: {
      rocq-core = pkgs.rocq-core_9_0;
    }
  );
in
pkgs.lib.makeScope pkgs.newScope (self: {
  stdpp = self.callPackage ./stdpp.nix { };
  iris = self.callPackage ./iris.nix { };
})
