#!/bin/bash

PROJECT=$1

cd ~/GitHub/"$PROJECT"/AppImage_arm64/usr/lib64
mkdir -p qt6/plugins/platforms
cp -prf /usr/lib64/qt6/plugins/platforms/{libqxcb*,libqwayland*} qt6/plugins/platforms
cp -prf /usr/lib64/qt6/plugins/wayland* qt6/plugins/
