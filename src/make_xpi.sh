#!/bin/bash

SRCDIR=`dirname $0`
cd $SRCDIR

GITROOT=".."
XPIDIR="../xpi"

if [ ! -d "$XPIDIR" ]; then
	mkdir $XPIDIR
fi

# version with "v" v2.0.0
VVERSION=`cat .version`

# version without v: 2.0.0
VERSION=$(echo $VVERSION | sed s/v//)

# release version
zip -FS -r $XPIDIR/correct_identity_${VVERSION}.xpi LICENSE THIRD_PARTY_NOTICES.md VENDOR.md *.html scripts _locales icons schema.json manifest.json
cp $XPIDIR/correct_identity_${VVERSION}.xpi $GITROOT/correct_identity.xpi
echo

cd $XPIDIR
zip -FS correct_identity_${VVERSION}_xpi.zip correct_identity_${VVERSION}.xpi
cp correct_identity_${VVERSION}_xpi.zip $GITROOT/correct_identity_xpi.zip

cd $SRCDIR
