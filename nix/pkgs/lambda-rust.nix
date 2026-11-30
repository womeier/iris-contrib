{
  rocqDefaultVersion,
  rocqPackages,
  rocqReleases,
  iris,
  version ? null,
  ...
}:

with rocqPackages;
with rocqPackages.lib;
let
  releases = [
    {
      version = "nightly";
      sha256 = readFile ./nightly-pins/lambda-rust;

      constraints = {
        iris = lib.versions.isEq "nightly";
      };
    }
  ];
in
mkRocqDerivation rec {
  inherit version;
  pname = "lambda-rust";

  domain = "gitlab.mpi-sws.org";
  owner = "iris";
  repo = "lambda-rust";

  defaultVersion = rocqDefaultVersion propagatedBuildInputs releases;
  release = rocqReleases releases;

  releaseRev = v: if v == "nightly" then "master" else v;

  propagatedBuildInputs = [ iris ];

  meta = {
    description = "LambdaRust Coq formalization";
    homepage = "https://gitlab.mpi-sws.org/iris/lambda-rust";
    license = lib.licenses.bsd3;
  };
}
