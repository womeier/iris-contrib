{
  rocqPackages,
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
      sha256 = "sha256-gEs/phsYIHCTqhF+GILcO1Iue7nUzgs/sVlS3BaORiI=";

      constraints = {
        iris = lib.versions.isEq "4.5.0";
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

  defaultVersion = getRocqDefaultVersion propagatedBuildInputs releases;
  release = getRocqReleases releases;

  propagatedBuildInputs = [ iris ];

  meta = {
    description = "LambdaRust Coq formalization";
    homepage = "https://gitlab.mpi-sws.org/iris/lambda-rust";
    license = lib.licenses.bsd3;
  };
}
