#!/bin/bash
set -e

meson setup build-64 \
  --prefix=/usr \
  --libdir=lib \
  --buildtype=release \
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

ninja -C build-64
