{ packages, pkgs }:

rec {
  stdpp-9_0-9_0-1_12 = packages.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdlib = pkgs.rocqPackages_9_0.stdlib;
    version = "1.12.0";
  };

  stdpp-9_1-9_0-1_12 = packages.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdlib = pkgs.rocqPackages_9_1.stdlib;
    version = "1.12.0";
  };

  stdpp-9_0-9_0-1_13 = packages.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdlib = pkgs.rocqPackages_9_0.stdlib;
    version = "1.13.0";
  };

  stdpp-9_1-9_0-1_13 = packages.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdlib = pkgs.rocqPackages_9_1.stdlib;
    version = "1.13.0";
  };

  iris-9_0-9_0-1_12-4_4 = packages.iris.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdpp = stdpp-9_0-9_0-1_12;
    version = "4.4.0";
  };

  iris-9_1-9_0-1_12-4_4 = packages.iris.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdpp = stdpp-9_1-9_0-1_12;
    version = "4.4.0";
  };

  iris-9_0-9_0-1_13-4_5 = packages.iris.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdpp = stdpp-9_0-9_0-1_13;
    version = "4.5.0";
  };

  iris-9_1-9_0-1_13-4_5 = packages.iris.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdpp = stdpp-9_1-9_0-1_13;
    version = "4.5.0";
  };

  lifetime-logic-9_0-9_0-1_13-4_5 = packages.lifetime-logic.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    iris = iris-9_0-9_0-1_13-4_5;
  };

  lifetime-logic-9_1-9_0-1_13-4_5 = packages.lifetime-logic.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    iris = iris-9_1-9_0-1_13-4_5;
  };

  lambda-rust-9_0-9_0-1_13-4_5 = packages.lifetime-logic.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    iris = iris-9_0-9_0-1_13-4_5;
  };

  lambda-rust-9_1-9_0-1_13-4_5 = packages.lifetime-logic.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    iris = iris-9_1-9_0-1_13-4_5;
  };
}
