_: pkgs:

let
  packages = self: {
    stdpp = self.callPackage ./stdpp.nix { };
    iris = self.callPackage ./iris.nix { };
    iris-contrib = self.callPackage ./iris-contrib.nix {
      iris = self.iris.override { version = "nightly"; };
    };

    lifetime-logic = self.callPackage ./lifetime-logic.nix {
      iris = self.iris.override { version = "nightly"; };
    };

    lambda-rust = self.callPackage ./lambda-rust.nix {
      iris = self.iris.override { version = "nightly"; };
    };
  };
in

with pkgs.lib;
let
  rocqDefaultVersion =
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
      nightlies = filter ({ version, ... }: version == "nightly") versions;
      releases = filter ({ version, ... }: version != "nightly") versions;
      sortedVersions = releases ++ nightlies;
    in
    pkgs.rocqPackages.lib.switch
      (mkVersions (lists.unique (flatten (map fetchRocqDeps drvs))) sortedVersions)
      (map mkCase versions)
      null;

  rocqReleases = foldl' (acc: { version, sha256, ... }: acc // { ${version}.sha256 = sha256; }) { };

  mkRocqPackages =
    base:
    base.overrideScope (
      _: prev:
      makeScope pkgs.newScope (
        self:
        {
          inherit rocqDefaultVersion rocqReleases;
          inherit (prev) stdlib;
        }
        // packages self
      )
    );
in
{
  rocqPackages = mkRocqPackages pkgs.rocqPackages;

  rocqPackages_9_0 = mkRocqPackages pkgs.rocqPackages_9_0;
  rocqPackages_9_1 = mkRocqPackages pkgs.rocqPackages_9_1;
}
