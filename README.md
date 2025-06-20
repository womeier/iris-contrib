# Iris Contributions

This repository contains unstable additions to [Iris](https://gitlab.mpi-sws.org/iris/iris) and [stdpp](https://gitlab.mpi-sws.org/iris/stdpp) without stability guarantees.
We only guarantee that this repository builds successfully and remains in-sync with the Iris master branch.

Please note that definitions may be renamed without prior notice, and migrations scripts may not be provided.
Only a CHANGELOG file will be maintained, showing any additions, modifications or deletions.

This repository only contains utility lemmas, with no additional tactics.

## Prerequisites

This version is known to compile with:
 - Rocq 9.0.0
 - A development version of [Iris](https://gitlab.mpi-sws.org/iris/iris)

## Building from source

When building from source, we recommend to use opam (2.0.0 or newer) for installing the dependencies.
This requires the following two repositories:
```
opam repo add rocq-released https://rocq-prover.org/opam/released
opam repo add iris-dev https://gitlab.mpi-sws.org/iris/opam.git
```

Once you got opam set up, run `make build-dep` to install the right versions of the dependencies.

Run `make -jN` to build the full development, where `N` is the number of your CPU cores.

To update, do `git pull`.  After an update, the development may fail to compile because of outdated dependencies.
To fix that, please run `opam update` followed by `make build-dep`.


## Contributions

We keep reviewing lightweight, only ensuring that CI passes.
For maintainability purposes, CI ensures that there are no warnings and that no auto-generated names are used in proofs.

Our verification setup adds the flag `Set Mangle Names.`.


## Style guide

The contribution:
 - MUST NOT use any dependencies other than those already present;
 - MUST NOT add user-defined `Ltac`/`Ltac2` tactics.
 - SHOULD be placed in the most relevant file and surrounding lemmas;
 - MAY have documentation, using `coqdoc`.

The proof definition MUST follow the Iris proof style.
As an example, the definitions MUST use the same Unicode symbols as those used in `stdpp`/`Iris`.

The content of the proofs is not reviewed, and therefore you:
 - CAN use any proof style, including `ssreflect`;
 - SHOULD NOT include comments, unless they are for quick documentation purposes.

Even if not reviewed, it is encouraged to follow the [Iris proof style](https://gitlab.mpi-sws.org/iris/iris/-/blob/master/docs/style_guide.md), especially to facilitate potential upstreaming into `stdpp` or `iris`.


## License

This repository is under BSD-3-clause license, and so all contributions to this repository are under the BSD-3-clause license.
This ensures that we can always upstream contributions from this repository into `stdpp` or `Iris`.
