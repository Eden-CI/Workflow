#!/bin/sh -eux

# SPDX-FileCopyrightText: Copyright 2026 Eden Emulator Project
# SPDX-License-Identifier: GPL-3.0-or-later

EXTRA_PACKAGES="https://raw.githubusercontent.com/pkgforge-dev/Anylinux-AppImages/refs/heads/main/useful-tools/get-debloated-pkgs.sh"

echo "Installing build dependencies..."
echo "---------------------------------------------------------------"
set -- \
	base-devel \
	boost-libs \
	boost \
	catch2 \
	clang \
	cmake \
	curl \
	enet \
	ffnvcodec-headers \
	gamemode \
	git \
	glslang \
	inetutils \
	jq \
    kvantum \
	libva \
	libvdpau \
	libvpx \
	libxcursor \
	libxss \
	lld \
	llvm \
    lxqt-qtplugin \
	nasm \
	ninja \
	patchelf \
	pulseaudio \
	pulseaudio-alsa \
	python-requests \
	qt6ct \
	qt6-tools \
	qt6-charts \
	spirv-headers \
	strace \
	unzip \
	vulkan-headers \
	vulkan-mesa-layers \
	vulkan-utility-libraries \
	wget \
	wireless_tools \
	xcb-util-cursor \
	xcb-util-image \
	xcb-util-renderutil \
	xcb-util-wm \
	xorg-server-xvfb \
	zip \
	zsync

if [ "$(uname -m)" = 'x86_64' ]; then
	set -- "$@" haskell-gnutls svt-av1
fi

# pacman moment
for _ in 1 2 3; do
	if pacman -Syu --noconfirm --overwrite "*" "$@"; then break; fi
done

# GCC 16.2.1 is somehow still not in the ALARM repos
# so use a manually compiled version instead
if [ "$TARGET" = "aarch64" ]; then
	mkdir -p pkg
	wget https://github.com/crueter-ci/gcc/releases/download/16.2.1/gcc-packages.tar.zst
	tar xf gcc-packages.tar.zst -C pkg
	pacman -U --noconfirm pkg/*.pkg.*

	rm -rf pkg gcc-packages.tar.zst
fi

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
wget --retry-connrefused --tries=30 "$EXTRA_PACKAGES"
chmod +x get-debloated-pkgs.sh
./get-debloated-pkgs.sh --add-mesa qt6-base-mini libxml2-mini opus-mini

echo "All done!"
echo "---------------------------------------------------------------"
