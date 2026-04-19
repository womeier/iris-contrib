{
  rocqPackages,
  iris,
  ...
}:

with rocqPackages;
mkRocqDerivation {
  pname = "iris-contrib";

  src = ./../..;
  version = "nightly";

  propagatedBuildInputs = [ iris ];

  meta = {
    description = "Community contributions to the Higher-Order Concurrent Separation Logic Framework Iris";
    homepage = "https://gitlab.mpi-sws.org/iris/iris-contrib";
    license = lib.licenses.bsd3;
  };
}
