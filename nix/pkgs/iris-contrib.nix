{
  mkRocqDerivation,
  rocqPackages,
  iris,
}:

with rocqPackages;
mkRocqDerivation {
  pname = "iris-contrib";

  src = ./../..;
  version = "nightly";

  propagatedBuildInputs = [ iris ];

  meta = {
    homepage = "https://gitlab.mpi-sws.org/iris/iris-contrib";
    license = lib.licenses.bsd3;
  };
}
