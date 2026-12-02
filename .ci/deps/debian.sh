#!/bin/sh -e

# TODO(crueter): surely there's *some* way to dedupe this... right???

apt update
apt install -y --reinstall gpg ca-certificates
update-ca-certificates

wget -O - https://apt.kitware.com/keys/kitware-archive-latest.asc 2>/dev/null \
	| gpg --dearmor - | tee /usr/share/keyrings/kitware-archive-keyring.gpg >/dev/null

echo 'deb [signed-by=/usr/share/keyrings/kitware-archive-keyring.gpg] https://apt.kitware.com/ubuntu/ resolute main' \
	| tee /etc/apt/sources.list.d/kitware.list >/dev/null

# all versions...?
set -- autoconf glslang-tools cmake git gcc-16 g++-16 ninja-build \
    qt6-tools-dev libtool nasm pkg-config nlohmann-json3-dev spirv-headers \
    libglu1-mesa-dev libhidapi-dev libpulse-dev libudev-dev \
    libxcb-icccm4 libxcb-image0 libxcb-keysyms1 libxcb-render-util0 \
    libxcb-xinerama0 libxcb-xkb1 libxext-dev libxkbcommon-x11-0 mesa-common-dev \
    qt6-base-private-dev libenet-dev libsimpleini-dev libcpp-jwt-dev libfmt-dev \
    liblz4-dev libzstd-dev libssl-dev libavfilter-dev libavcodec-dev \
    libswscale-dev zlib1g-dev libva-dev libvdpau-dev \
    libcubeb-dev libvulkan-dev spirv-tools libusb-1.0-0-dev \
    libqt6core5compat6 libquazip1-qt6-dev libopus-dev qt6-charts-dev \
	libfrozen-dev libvulkan-memory-allocator-dev libsdl3-dev \
	libasound2t64 libboost-context-dev libboost-fiber-dev libcpp-httplib-dev \
	vulkan-utility-libraries-dev

apt update
apt install -y "$@"

cmake --version