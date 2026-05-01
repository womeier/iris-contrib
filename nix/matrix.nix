# This file defines every possible combination of dependencies for a specific project:
#  - `nix flake check` for building each derivations, or;
#  - `nix build .#checks.x86_64-linux.lambda-rust-9_1-9_0-1_13-4_5` for a specific derivation.
#
# The naming convention is to append the version for each dependency, as follows:
# <project>-<rocq version>-<stdlib version>-<stdpp version>[-<iris-version>[-<project-version>]]

{ pkgs }:

rec {
  stdpp-9_0-9_0-1_12 = pkgs.rocqPackages_9_0.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdlib = pkgs.rocqPackages_9_0.stdlib;
    version = "1.12.0";
  };

  stdpp-9_1-9_0-1_12 = pkgs.rocqPackages_9_1.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdlib = pkgs.rocqPackages_9_1.stdlib;
    version = "1.12.0";
  };

  stdpp-9_0-9_0-1_13 = pkgs.rocqPackages_9_0.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdlib = pkgs.rocqPackages_9_0.stdlib;
    version = "1.13.0";
  };

  stdpp-9_1-9_0-1_13 = pkgs.rocqPackages_9_1.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdlib = pkgs.rocqPackages_9_1.stdlib;
    version = "1.13.0";
  };

  stdpp-9_0-9_0-nightly = pkgs.rocqPackages_9_0.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdlib = pkgs.rocqPackages_9_0.stdlib;
    version = "nightly";
  };

  stdpp-9_1-9_0-nightly = pkgs.rocqPackages_9_1.stdpp.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdlib = pkgs.rocqPackages_9_1.stdlib;
    version = "nightly";
  };

  iris-9_0-9_0-1_12-4_4 = pkgs.rocqPackages_9_0.iris.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdpp = stdpp-9_0-9_0-1_12;
    version = "4.4.0";
  };

  iris-9_1-9_0-1_12-4_4 = pkgs.rocqPackages_9_1.iris.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdpp = stdpp-9_1-9_0-1_12;
    version = "4.4.0";
  };

  iris-9_0-9_0-1_13-4_5 = pkgs.rocqPackages_9_0.iris.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdpp = stdpp-9_0-9_0-1_13;
    version = "4.5.0";
  };

  iris-9_1-9_0-1_13-4_5 = pkgs.rocqPackages_9_1.iris.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdpp = stdpp-9_1-9_0-1_13;
    version = "4.5.0";
  };

  iris-9_0-9_0-nightly = pkgs.rocqPackages_9_0.iris.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    stdpp = stdpp-9_0-9_0-nightly;
    version = "nightly";
  };

  iris-9_1-9_0-nightly = pkgs.rocqPackages_9_1.iris.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    stdpp = stdpp-9_1-9_0-nightly;
    version = "nightly";
  };

  lifetime-logic-9_0-9_0-nightly = pkgs.rocqPackages_9_0.lifetime-logic.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    iris = iris-9_0-9_0-nightly;
  };

  lifetime-logic-9_1-9_0-nightly = pkgs.rocqPackages_9_1.lifetime-logic.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    iris = iris-9_1-9_0-nightly;
  };

  lambda-rust-9_0-9_0-nightly = pkgs.rocqPackages_9_0.lifetime-logic.override {
    rocqPackages = pkgs.rocqPackages_9_0;
    iris = iris-9_0-9_0-nightly;
  };

  lambda-rust-9_1-9_0-nightly = pkgs.rocqPackages_9_1.lifetime-logic.override {
    rocqPackages = pkgs.rocqPackages_9_1;
    iris = iris-9_1-9_0-nightly;
  };
}
