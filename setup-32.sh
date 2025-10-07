#!/bin/bash
set -e

meson setup build-32 \
  --prefix=/usr \
  --libdir=lib32 \
  --buildtype=release \
  --cross-file=cross-i686.txt \
  -Dintel=disabled \
  -Dradeon=enabled \
  -Damdgpu=enabled \
  -Dnouveau=enabled \
  -Dvmwgfx=enabled \
  -Dfreedreno=disabled \
  -Domap=disabled \
  -Detnaviv=disabled \
  -Dinstall-test-programs=false \
  -Dvalgrind=disabled

ninja -C build-32