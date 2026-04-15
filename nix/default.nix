final: prev: {
  lib = prev.lib // {
    removeScopeAttrs =
      attrs:
      removeAttrs attrs [
        "callPackage"
        "mkRocqDerivation"
        "newScope"
        "overrideScope"
        "rocqPackages"
        "packages"
      ];
  };
}
