{
  rocqDefaultVersion,
  rocqPackages,
  rocqReleases,
  stdpp,
  version ? null,
  ...
}:

with rocqPackages;
with rocqPackages.lib;
let
  releases = [
    {
      version = "nightly";
      sha256 = readFile ./nightly-pins/iris;

      constraints = {
        stdpp = lib.versions.isEq "nightly";
      };
    }
    {
      version = "4.5.0";
      sha256 = "sha256-oGqo+W1prLtAwRwo2U15VGhmrkDIPPE6uMbNrTa8iAQ=";

      constraints = {
        stdpp = lib.versions.isEq "1.13.0";
      };
    }
    {
      version = "4.4.0";
      sha256 = "sha256-zpuaIdH2ScOuZB0Vt1TEHAbsmcT1DyoDsJpftT1M7qw=";

      constraints = {
        stdpp = lib.versions.isEq "1.12.0";
      };
    }
  ];
in
mkRocqDerivation rec {
  inherit version;
  pname = "iris";

  domain = "gitlab.mpi-sws.org";
  owner = "iris";
  repo = "iris";

  defaultVersion = rocqDefaultVersion propagatedBuildInputs releases;
  release = rocqReleases releases;

  releaseRev =
    v:
    if v == "nightly" then
      "master"
    else if lib.length (lib.splitVersion v) == 3 then
      "iris-${v}"
    else
      v;

  propagatedBuildInputs = [ stdpp ];

  preBuild = ''
    sed -i -e 's/"$(COQBIN)coq_makefile"/"$(COQBIN)rocq" makefile/g' Makefile
  '';

  meta = {
    description = "Rocq development of the Iris Project";
    homepage = "https://gitlab.mpi-sws.org/iris/iris";
    license = lib.licenses.bsd3;
  };
}
