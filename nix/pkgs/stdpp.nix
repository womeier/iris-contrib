{
  mkRocqDerivation,
  stdlib ? rocqPackages.stdlib,
  rocqPackages,
  version ? null,
}:

with rocqPackages;
let
  case = case: out: { inherit case out; };
  versions = with lib.versions; [
    (case (range "9.0" "9.2") "1.13.0")
    (case (range "9.0" "9.1") "1.12.0")
  ];
in
mkRocqDerivation {
  pname = "stdpp";
  domain = "gitlab.mpi-sws.org";
  owner = "iris";

  inherit version;
  defaultVersion = lib.switch rocq-core.rocq-version versions null;

  release = {
    "1.13.0".sha256 = "sha256-2o8YMkKbXrKHwtfpkdAovxl+2NZZk958GjSSd9wcEIU=";
    "1.12.0".sha256 = "sha256-2o8YMkKbXrKHwtfpkdAovxl+2NZZk958GjSSd9wcEIU=";
  };
  releaseRev =
    v:
    if v == "1.12.0" then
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
    description = "Extended “Standard Library” for Coq";
    license = lib.licenses.bsd3;
  };
}
