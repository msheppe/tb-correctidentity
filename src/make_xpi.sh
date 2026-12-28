#!/bin/bash

GITROOT=".."
XPIDIR="../xpi"

if [ ! -d "$XPIDIR" ]; then
	mkdir $XPIDIR
fi

# version with "v" v2.0.0
VVERSION=`cat .version`

# version without v: 2.0.0
VERSION=$(echo $VVERSION | sed s/v//)

# create a backup
cp manifest.json manifest.json_backup

# release version
zip -FS -r $XPIDIR/correct_identity_${VVERSION}.xpi LICENSE THIRD_PARTY_NOTICES.md VENDOR.md *.html scripts _locales icons schema.json manifest.json
cp $XPIDIR/correct_identity_${VVERSION}.xpi $GITROOT/correct_identity.xpi
echo

# development version without "strict_max_version"
sed -i '/"strict_max_version":/d' manifest.json
sed -i 's/\("strict_min_version":[^,]*\),/\1/' manifest.json
zip -FS -r $XPIDIR/correct_identity_${VVERSION}_dev.xpi LICENSE THIRD_PARTY_NOTICES.md VENDOR.md *.html scripts _locales icons schema.json manifest.json
cp $XPIDIR/correct_identity_${VVERSION}_dev.xpi $GITROOT/correct_identity_dev.xpi
echo

# revert to backup
mv manifest.json_backup manifest.json

echo
savedir=`pwd`
cd $XPIDIR
zip -FS correct_identity_${VVERSION}_xpi.zip correct_identity_${VVERSION}.xpi correct_identity_${VVERSION}_dev.xpi
cp correct_identity_${VVERSION}_xpi.zip $GITROOT/correct_identity_xpi.zip
cd $savedir
