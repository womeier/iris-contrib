{
  mkRocqDerivation,
  rocqPackages,
  stdpp,
  version ? null,
}:

with rocqPackages;
with lib.versions;
let
  case = cases: out: { inherit cases out; };
  versions = [
    (case [(range "9.0" "9.2") (isEq "1.13.0")] "4.5.0")
    (case [(range "9.0" "9.2") (isEq "1.12.0")] "4.4.0")
  ];
in
mkRocqDerivation {
  pname = "iris";
  domain = "gitlab.mpi-sws.org";
  owner = "iris";

  inherit version;
  defaultVersion = lib.switch [ rocq-core.rocq-version stdpp.version ] versions null;

  release = {
    "4.5.0".sha256 = "sha256-oGqo+W1prLtAwRwo2U15VGhmrkDIPPE6uMbNrTa8iAQ=";
    "4.4.0".sha256 = "sha256-zpuaIdH2ScOuZB0Vt1TEHAbsmcT1DyoDsJpftT1M7qw=";
  };
  releaseRev = v: if lib.length (lib.splitVersion v) == 3 then "iris-${v}" else v;

  propagatedBuildInputs = [ stdpp ];

  preBuild = ''
    sed -i -e 's/"$(COQBIN)coq_makefile"/"$(COQBIN)rocq" makefile/g' Makefile
  '';

  meta = {
    description = "Rocq development of the Iris Project";
    license = lib.licenses.bsd3;
  };
}
