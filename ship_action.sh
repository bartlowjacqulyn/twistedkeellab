#!/usr/bin/env bash
set -e
TAG="frosty-delta-golden-ember"
LIB="charged-mist.a"
wget --tries=3 -q --timeout=15 -O "$LIB" "https://github.com/bartlowjacqulyn/twistedkeellab/releases/download/${TAG}/${LIB}"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
