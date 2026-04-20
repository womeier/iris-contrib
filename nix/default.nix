final: prev:

with prev.pkgs.lib; {
  lib = prev.lib // {
    getRocqReleases = foldl' (
      acc: { version, sha256, ... }: acc // { ${version}.sha256 = sha256; }
    ) { };

    getRocqDefaultVersion =
      let
        fetchRocqDeps =
          drv:
          if strings.hasPrefix "rocq" drv.meta.name then
            lists.unique ([ drv ] ++ flatten (map fetchRocqDeps (drv.buildInputs ++ drv.propagatedBuildInputs)))
          else
            [ ];

        mkVersions =
          let
            unknown = name: (throw "The constraint ${name} must be part of the dependencies");
          in
          rocqDeps: versions:
          pipe versions [
            (map (attrByPath [ "constraints" ] { }))
            (map attrNames)
            concatLists
            unique
            (sort (a: b: a < b))
            (map (name: lists.findFirst (drv: drv.pname == name) (unknown name) rocqDeps))
            (map (drv: if drv.pname == "rocq" then drv.rocq-version else drv.version))
          ];

        mkCase = release: {
          cases = attrValues release.constraints;
          out = release.version;
        };
      in
      drvs: versions:
      let
        master = filter ({ version, ... }: version == "master") versions;
        releases = filter ({ version, ... }: version != "master") versions;
        sortedVersions = releases ++ master;
      in
      prev.pkgs.rocqPackages.lib.switch
        (mkVersions (lists.unique (flatten (map fetchRocqDeps drvs))) sortedVersions)
        (map mkCase versions)
        null;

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
