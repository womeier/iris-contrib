{ packages, pkgs }:

rec {
  stdpp_9_0__9_0__1_12 = packages.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdlib = pkgs.rocqPackages_9_0.stdlib;
    version = "1.12.0";
  };

  stdpp_9_1__9_0__1_12 = packages.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdlib = pkgs.rocqPackages_9_1.stdlib;
    version = "1.12.0";
  };

  stdpp_9_0__9_0__1_13 = packages.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdlib = pkgs.rocqPackages_9_0.stdlib;
    version = "1.13.0";
  };

  stdpp_9_1__9_0__1_13 = packages.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdlib = pkgs.rocqPackages_9_1.stdlib;
    version = "1.13.0";
  };

  iris_9_0__9_0__1_12__4_4 = packages.iris.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdpp = stdpp_9_0__9_0__1_12;
    version = "4.4.0";
  };

  iris_9_1__9_0__1_12__4_4 = packages.iris.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdpp = stdpp_9_1__9_0__1_12;
    version = "4.4.0";
  };

  iris_9_0__9_0__1_13__4_5 = packages.iris.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdpp = stdpp_9_0__9_0__1_13;
    version = "4.5.0";
  };

  iris_9_1__9_0__1_13__4_5 = packages.iris.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdpp = stdpp_9_1__9_0__1_13;
    version = "4.5.0";
  };
}
