#!/bin/bash -e

. /etc/os-release
print_usage() {
    echo "build_deb.sh --reloc-pkg build/scylla-cqlsh-package.tar.gz [--scylla-release 2027.1]"
    echo "  --reloc-pkg specify relocatable package path"
    echo "  --scylla-release release the package on its own, for the scylla-python3 of scylla X.Y;"
    echo "                   without it the package is built as scylladb.git builds it"
    echo "  --builddir specify Debian package build path"
    exit 1
}

RELOC_PKG=build/scylla-cqlsh-package.tar.gz
BUILDDIR=build/debian
while [ $# -gt 0 ]; do
    case "$1" in
        "--reloc-pkg")
            RELOC_PKG=$2
            shift 2
            ;;
        "--scylla-release")
            SCYLLA_PYTHON3_RELEASE=$2
            shift 2
            ;;
        "--builddir")
            BUILDDIR="$2"
            shift 2
            ;;
        *)
            print_usage
            ;;
    esac
done

# --scylla-release: a package released on its own. The bundled compiled modules only run
# on the python they were built for, so it takes the scylla-python3 of that one scylla
# release, and no other. scylladb.git doesn't pass it, and gets the package it always had.
if [ -n "$SCYLLA_PYTHON3_RELEASE" ]; then
    if [[ ! "$SCYLLA_PYTHON3_RELEASE" =~ ^([0-9]+)\.([0-9]+)$ ]]; then
        echo "--scylla-release must be X.Y"
        print_usage
    fi
    SCYLLA_PYTHON3_NEXT_RELEASE=${BASH_REMATCH[1]}.$((10#${BASH_REMATCH[2]} + 1))
fi

RELOC_PKG=$(readlink -f $RELOC_PKG)
rm -rf "$BUILDDIR"/scylla-package "$BUILDDIR"/scylla-package.orig "$BUILDDIR"/debian
mkdir -p "$BUILDDIR"/scylla-package
tar -C "$BUILDDIR"/scylla-package -xpf $RELOC_PKG
cd "$BUILDDIR"/scylla-package

mv scylla-cqlsh/debian debian
if [ -n "$SCYLLA_PYTHON3_RELEASE" ]; then
    # cqlsh has its own version numbers (6.x), lower than the scylla versions (2026.x) the
    # package had while it was built in scylladb.git: the epoch keeps upgrades working.
    # X.Y.Z-R-1 becomes 1:X.Y.Z-R.
    sed -i -E '1s/\(([^()]*)-1\)/(1:\1)/' debian/changelog
    sed -i -E "s/^Depends: (.*)-python3 \(= \\$\{binary:Version\}\)$/Depends: \1-python3 (>= $SCYLLA_PYTHON3_RELEASE~), \1-python3 (<< $SCYLLA_PYTHON3_NEXT_RELEASE~)/" debian/control
    if ! head -1 debian/changelog | grep -q '(1:' || grep -q -- '-python3 (= ' debian/control; then
        echo "can't set the epoch and the scylla-python3 dependency in debian/"
        exit 1
    fi
fi
PKG_NAME=$(dpkg-parsechangelog --show-field Source)
# The .orig.tar.gz is named after the upstream version: no epoch, no Debian revision.
PKG_VERSION=$(dpkg-parsechangelog --show-field Version |sed -e 's/^[0-9]*://' -e 's/-[^-]*$//')
ln -fv $RELOC_PKG ../"$PKG_NAME"_"$PKG_VERSION".orig.tar.gz
debuild -rfakeroot -us -uc
