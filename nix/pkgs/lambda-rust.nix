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
      version = "master";
      sha256 = readFile ./upstream-pins/lambda-rust;

      constraints = {
        iris = lib.versions.isEq "master";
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

  propagatedBuildInputs = [ iris ];

  meta = {
    description = "LambdaRust Coq formalization";
    homepage = "https://gitlab.mpi-sws.org/iris/lambda-rust";
    license = lib.licenses.bsd3;
  };
}
