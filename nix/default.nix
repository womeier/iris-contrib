final: prev:

with prev.pkgs.lib; {
  lib = prev.lib // {
    getRocqReleases = builtins.foldl' (
      acc: { version, sha256, ... }: acc // { ${version}.sha256 = sha256; }
    ) { };

    getRocqDefaultVersion =
      rocqPackages: versions:
      let
        getVersions = flip pipe [
          (map (attrByPath [ "constraints" ] { }))
          (map builtins.attrNames)
          builtins.concatLists
          unique
          (lists.sort (a: b: a < b))
          (map (name: rocqPackages.${name}))
          (map (drv: if drv.pname == "rocq" then drv.rocq-version else drv.version))
        ];

        getCase =
          release:
          {
            cases = attrValues release.constraints;
            out = release.version;
          };
      in
      rocqPackages.lib.switch (getVersions versions) (map getCase versions) null;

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
