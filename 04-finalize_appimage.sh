#!/bin/bash

PROJECT=$1

cd ~/GitHub/"$PROJECT"/AppImage_arm64/usr/lib64
mkdir -p qt6/plugins/platforms
for y in `ls qt5/plugins`; do
	cp -rf "/usr/lib64/qt6/plugins/$y" qt6/plugins/
done
cp -prf /usr/lib64/qt6/plugins/platforms/{libqxcb*,libqwayland*} qt6/plugins/platforms
cp -prf /usr/lib64/qt6/plugins/wayland* qt6/plugins/
rm -rf qt5
