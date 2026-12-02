#!/bin/sh -e

apt update
apt install -y curl

cmake_ver=4.5.1
dir="cmake-${cmake_ver}-linux-$(uname -m)"

curl -fsSL "https://github.com/Kitware/CMake/releases/download/v${cmake_ver}/$dir.tar.gz" \
	| tar xz -C /opt

ln -s "/opt/$dir/bin/cmake" /usr/local/bin/cmake
ln -s "/opt/$dir/bin/ctest" /usr/local/bin/ctest
ln -s "/opt/$dir/bin/cpack" /usr/local/bin/cpack

cmake --version

# all versions...?
set -- autoconf glslang-tools git gcc-16 g++-16 ninja-build \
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
