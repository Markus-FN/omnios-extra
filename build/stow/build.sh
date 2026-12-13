#!/usr/bin/bash
#
# CDDL HEADER ...

. ../../lib/build.sh

PROG=stow
#IMAGE=Image-ExifTool
VER=2.4.1
PKG=ooce/util/stow
SUMMARY="stow - symling farm manager"
DESC="GNU Stow is a symlink farm manager which takes distinct packages / 
of software and/or data located in separate directories on the filesystem, /
and makes them appear to be installed in the same place. For example, 
/usr/local/bin could contain symlinks to files within 
/usr/local/stow/emacs/bin, /usr/local/stow/perl/bin etc., 
and likewise recursively for any other subdirectories such 
as .../share, .../man, and so on. "
set_arch 64

set_mirror "ftp.gnu.org/gnu"
set_checksum sha256 "0d85a8513677e7923697bce42cdbb33d2b57af915abde1d0671e7ae80b2ef0b4"
#set_builddir $IMAGE"-"$VER

PERL_MAKE_TEST=1
#SKIP_LICENCES="Various"

OPREFIX=${PREFIX}
PREFIX+="/${PROG}"

CONFIGURE_OPTS+="
    --prefix=$PREFIX
    --bindir=$PREFIX/bin
    --with-pmdir=$PREFIX/bin/lib
    --mandir=$PREFIX/share/man
"

XFORM_ARGS="
    -DOPREFIX=${OPREFIX#/}
    -DPREFIX=${PREFIX#/}
    -DPROG=$PROG
    -DPKGROOT=$PROG
"

RUN_DEPENDS_IPS+="
   runtime/perl   
"

init
download_source $PROG $PROG $VER
prep_build
build
make_package
clean_up
