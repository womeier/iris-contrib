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
        iris = lib.versions.range "4.4.0" "4.5.0";
      };
    }
  ];
in
mkRocqDerivation rec {
  inherit version;
  pname = "lifetime-logic";

  domain = "gitlab.mpi-sws.org";
  owner = "iris";
  repo = "lambda-rust";

  defaultVersion = getRocqDefaultVersion propagatedBuildInputs releases;
  release = getRocqReleases releases;

  propagatedBuildInputs = [ iris ];

  configurePhase = ''
    sed -i -e '27,$d' ./make-package
    ./make-package lifetime
  '';

  makeFlags = [
    "-f Makefile.package.lifetime"
  ];

  meta = {
    description = "Lifetime Logic Coq formalization";
    homepage = "https://gitlab.mpi-sws.org/iris/lambda-rust";
    license = lib.licenses.bsd3;
  };
}
