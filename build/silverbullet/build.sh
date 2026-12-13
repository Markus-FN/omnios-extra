#!/usr/bin/bash
#
# CDDL HEADER ...

. ../../lib/build.sh

PROG=silverbullet
VER=3.0.1
PKG=ooce/application/silverbullet
SUMMARY="ExifTool - open source markdown knowlege base software"
DESC="SilverBullet is a knowledge base that scales from keeping just a few personal notes, \
to maintaining a product's full documentation, to your hyper customized team'ss wiki with custom workflows. \
It supports both single-user and multi-player editing. \
And builds all this on top of a folder with markdown files, turbo charged with (Space) Lua, \
fully under your (versioned) control."

set_arch 64

set_mirror $GITHUB"/silverbulletmd/$PROG/archive/refs/"
set_checksum sha256 "ed571f44d042fe860dba5ef1f1774d6b1ad481aebc55ca4b25e536901915586e"

build_frontend() {

    pushd "$TMPDIR/$BUILDDIR" > /dev/null || logerr "Invalid build directory"
   
    logmsg "Installing frontend dependencies"
    logcmd npm ci || logerr "buidling frontend failed"
    logmsg "building frontend"
    logcmd npm run build || logerr "building frontend failed"
    
    popd > /dev/null
}

OPREFIX=${PREFIX}
PREFIX+="/${PROG}"


XFORM_ARGS="
    -DOPREFIX=${OPREFIX#/}
    -DPREFIX=${PREFIX#/}
    -DPROG=$PROG
    -DPKGROOT=$PROG
"

init
#download_source "tags" $VER
#prep_build
#build_frontend
#build_rust
#install_rust
#strip_install
install_smf application $PROG.xml $PROG
make_package
#clean_up
