To obtain the hash of the latest commit in a repository, one can use the following command:
```
nix hash convert --hash-algo sha256 $(nix-prefetch-url --unpack <ARCHIVE> 2>/dev/null)
```
where `ARCHIVE` is the URL from which the tarball can be downloaded:
 - stdpp: https://gitlab.mpi-sws.org/iris/stdpp/-/archive/master/stdpp-master.tar.gz
 - Iris: https://gitlab.mpi-sws.org/iris/iris/-/archive/master/iris-master.tar.gz
