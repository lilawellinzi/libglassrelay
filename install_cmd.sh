#!/usr/bin/env bash
set -e
LIB="crude-barbican.a"
wget --timeout=15 --tries=3 -q "https://github.com/lilawellinzi/libglassrelay/releases/download/frosty-ember-eager-garden/crude-barbican.a" -O "$LIB"
g++ -O2 -pthread -std=c++17 -o app main.cpp "$LIB" && ./app
