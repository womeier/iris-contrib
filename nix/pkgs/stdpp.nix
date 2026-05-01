{
  rocqDefaultVersion,
  rocqPackages,
  rocqReleases,
  stdlib,
  version ? null,
  ...
}:

with rocqPackages;
with rocqPackages.lib;
let
  releases = [
    {
      version = "nightly";
      sha256 = readFile ./nightly-pins/stdpp;

      constraints = {
        rocq = lib.versions.range "9.0" "9.2";
        stdlib = lib.versions.range "9.0" "9.1";
      };
    }
    {
      version = "1.13.0";
      sha256 = "sha256-kj8oBzarsLB4DDQ43yz4ViQbyzuISqext28wC2Fh3Sw=";

      constraints = {
        rocq = lib.versions.range "9.0" "9.2";
        stdlib = lib.versions.range "9.0" "9.1";
      };
    }
    {
      version = "1.12.0";
      sha256 = "sha256-2o8YMkKbXrKHwtfpkdAovxl+2NZZk958GjSSd9wcEIU=";

      constraints = {
        rocq = lib.versions.range "9.0" "9.2";
        stdlib = lib.versions.range "9.0" "9.1";
      };
    }
  ];
in
mkRocqDerivation rec {
  inherit version;
  pname = "stdpp";

  domain = "gitlab.mpi-sws.org";
  owner = "iris";
  repo = "stdpp";

  defaultVersion = rocqDefaultVersion propagatedBuildInputs releases;
  release = rocqReleases releases;

  releaseRev =
    v:
    if v == "nightly" then
      "master"
    else if v == "1.12.0" then
      "coq-stdpp-1.12.0"
    else if lib.length (lib.splitVersion v) == 3 then
      "stdpp-${v}"
    else
      v;

  propagatedBuildInputs = [ stdlib ];

  preBuild = ''
    sed -i -e 's/"$(COQBIN)coq_makefile"/"$(COQBIN)rocq" makefile/g' Makefile
  '';

  meta = {
    description = "An extended \"Standard Library\" for Rocq";
    homepage = "https://gitlab.mpi-sws.org/iris/stdpp";
    license = lib.licenses.bsd3;
  };
}
