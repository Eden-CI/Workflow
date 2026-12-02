#!/bin/sh

# SPDX-FileCopyrightText: Copyright 2025 Eden Emulator Project
# SPDX-License-Identifier: GPL-3.0-or-later

brew update
brew install --formula --quiet \
  autoconf \
  automake \
  boost \
  Catch2 \
  cmake \
  create-dmg \
  enet \
  glslang \
  hidapi \
  libtool \
  libusb \
  lld \
  llvm \
  lz4 \
  ninja \
  openssl \
  opus \
  pkg-config \
  speexdsp \
  spirv-headers \
  vulkan-headers \
  vulkan-loader \
  vulkan-utility-libraries \
  zlib \
  zstd
