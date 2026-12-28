#!/bin/bash

SYSTEM=$1
PROJECT=$2

if [[ -z $PROJECT ]]; then
	PROJECT=$1
	SYSTEM=
fi

rm ~/GitHub/"$PROJECT"/AppImage_arm64/*.desktop

if [[ -n $SYSTEM ]]; then
	./appimagetool-955-aarch64.AppImage -s deploy ~/GitHub/"$PROJECT"/AppImage_arm64/usr/share/applications/*.desktop
else
	./appimagetool-955-aarch64.AppImage deploy ~/GitHub/"$PROJECT"/AppImage_arm64/usr/share/applications/*.desktop
fi

ln -s ~/GitHub/"$PROJECT"/AppImage_arm64/usr/share/applications/*.desktop ~/GitHub/"$PROJECT"/AppImage_arm64/