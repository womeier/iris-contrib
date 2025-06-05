# Iris Contributions

This repository contains unstable additions to Iris and stdpp without stability guarantees.
We only guarantee that this repo builds successfully and remains in-sync with Iris master.

## Prerequisites

This version is known to compile with:

 - Coq 9.0.0
 - A development version of [Iris](https://gitlab.mpi-sws.org/iris/iris)

## Building from source

When building from source, we recommend to use opam (2.0.0 or newer) for
installing the dependencies.  This requires the following two repositories:

    opam repo add coq-released https://coq.inria.fr/opam/released
    opam repo add iris-dev https://gitlab.mpi-sws.org/iris/opam.git

Once you got opam set up, run `make build-dep` to install the right versions
of the dependencies.

Run `make -jN` to build the full development, where `N` is the number of your
CPU cores.

To update, do `git pull`.  After an update, the development may fail to compile
because of outdated dependencies.  To fix that, please run `opam update`
followed by `make build-dep`.


## Contributions
We keep reviewing lightweight, only ensuring that CI passes.
CI ensures that there are no warnings and no auto-generated names are used in proofs.

TODO: describe how to check name mangling


## License
This repository is under BSD-3-clause license, and so all contributions to this repository are under the BSD-3-clause license.
This ensures that we can always upstream contributions from this repository into `stdpp` or `Iris`.

