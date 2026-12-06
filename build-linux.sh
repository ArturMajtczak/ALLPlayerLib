#!/usr/bin/env bash
# Build the two shared libraries in an empty working directory on Debian 13 amd64.
# Install the development packages required by the configure options first.
set -euo pipefail
archives=$(cd "$(dirname "$0")" && pwd)
build=$(mktemp -d)
prefix=${PREFIX:-"$build/prefix"}
mkdir -p "$prefix"
prefix=$(realpath "$prefix")
(cd "$archives" && sha256sum -c SHA256SUMS)
tar -xf "$archives/ffmpeg-9.1.tar.xz" -C "$build"
tar -xf "$archives/libvlc-dca343d.tar.xz" -C "$build"
mkdir -p "$build/ffmpeg-build" "$build/vlc-build"
cd "$build/ffmpeg-build"
"$build/ffmpeg-9.1/configure" --prefix="$prefix" \
    --enable-shared \
    --disable-static \
    --disable-ffplay \
    --disable-doc \
    --disable-debug \
    --disable-autodetect \
    --enable-pic \
    --enable-avcodec \
    --enable-avformat \
    --enable-avfilter \
    --enable-swscale \
    --enable-swresample \
    --enable-vaapi \
    --enable-vdpau \
    --enable-libdrm \
    --enable-ffnvcodec \
    --enable-nvdec \
    --enable-nvenc \
    --enable-zlib \
    --enable-bzlib \
    --enable-lzma \
    --enable-gnutls \
    --enable-libdav1d \
    --enable-libaom \
    --enable-libvpx \
    --enable-libopus \
    --enable-libvorbis \
    --enable-libsoxr \
    --enable-libpulse
make -j"${JOBS:-4}"
make install
export PKG_CONFIG_PATH="$prefix/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
export LD_LIBRARY_PATH="$prefix/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
test "$(pkg-config --modversion libavcodec)" = 63.24.100
pkg-config --exists ffnvcodec
cd "$build/libvlc-dca343d"
printf '%s\n' 'tree:dca343d9780d012d4e7396efbec0d2104ba8e404-allplayerx-ubuntu' > src/revision.txt
./bootstrap
cd "$build/vlc-build"
"$build/libvlc-dca343d/configure" --prefix="$prefix" \
    --disable-qt \
    --disable-skins2 \
    --disable-lua \
    --disable-dbus \
    --disable-notify \
    --enable-secret \
    --enable-chromecast \
    --enable-sout \
    --enable-vlm \
    --disable-dvdread \
    --disable-dvdnav \
    --enable-bluray \
    --enable-vcd \
    --enable-libplacebo \
    --enable-vulkan \
    --enable-vdpau \
    --disable-faad \
    --disable-mad \
    --disable-postproc \
    --enable-mpg123 \
    --enable-vpx \
    --enable-aom \
    --enable-dav1d \
    --enable-vorbis \
    --enable-ogg \
    --enable-flac \
    --enable-speex \
    --enable-samplerate \
    --enable-soxr \
    --enable-gnutls \
    --enable-avcodec \
    --enable-avformat \
    --enable-swscale \
    --enable-libva \
    --enable-nvdec \
    --enable-egl \
    --enable-gles2 \
    --enable-pipewire \
    --enable-pulse \
    --enable-libass \
    CFLAGS=-O2 \
    CXXFLAGS=-O2
make -j"${JOBS:-4}"
make install
printf 'Installed shared libraries in %s\n' "$prefix"
