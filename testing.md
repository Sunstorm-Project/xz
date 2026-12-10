# Solaris 7 SPARC testing

Built xz 5.8.4 with GCC 15.3 using the checksum-pinned source archive. Installed the exact release package on an emulated SPARCstation 4 with Solaris 7 and dependency checks enabled. Package integrity passed `pkgchk SSTxz`.

The installed xz compressed a fixture, passed the archive integrity check, and reproduced the original bytes on decompression.
