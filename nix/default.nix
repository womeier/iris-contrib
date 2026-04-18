final: prev:

with prev.pkgs.lib; {
  lib = prev.lib // {
    getRocqReleases = foldl' (
      acc: { version, sha256, ... }: acc // { ${version}.sha256 = sha256; }
    ) { };

    getRocqDefaultVersion =
      drvs: versions:
      let
        fetchRocqDeps =
          drv:
          if strings.hasPrefix "rocq" drv.meta.name then
            lists.unique ([ drv ] ++ flatten (map fetchRocqDeps (drv.buildInputs ++ drv.propagatedBuildInputs)))
          else
            [ ];

        mkVersions =
          rocqDeps:
          flip pipe [
            (map (attrByPath [ "constraints" ] { }))
            (map attrNames)
            concatLists
            unique
            (sort (a: b: a < b))
            (map (name: lists.findFirst (drv: drv.pname == name) null rocqDeps))
            (map (drv: if drv.pname == "rocq" then drv.rocq-version else drv.version))
          ];

        mkCase = release: {
          cases = attrValues release.constraints;
          out = release.version;
        };
      in
      prev.pkgs.rocqPackages.lib.switch
        (mkVersions (lists.unique (flatten (map fetchRocqDeps drvs))) versions)
        (map mkCase versions)
        null;

    useRocqMaster =
      drv: hash:
      prev.pkgs.rocqPackages.lib.overrideRocqDerivation {
        defaultVersion = "master";
        release."master".hash = hash;
      } drv;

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
