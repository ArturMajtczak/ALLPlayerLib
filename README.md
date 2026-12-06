# ALLPlayerLib

Source archives for the libVLC and FFmpeg libraries distributed with ALLPlayer 10.0 for Debian 13 amd64, package revision +2.

| Library | Source archive | Release identity |
| --- | --- | --- |
| Modified libVLC | [libvlc-dca343d.tar.xz](./libvlc-dca343d.tar.xz) | Git tree `dca343d9780d012d4e7396efbec0d2104ba8e404`, integration commit `70a2b9749f9512489b88cae1e03320fc5e53270f`, based on VideoLAN VLC commit `ce4af2f7eff10fce17911dcb71f32f05fb90c98b` |
| FFmpeg shared libraries | [ffmpeg-9.1.tar.xz](./ffmpeg-9.1.tar.xz) | Official FFmpeg 9.1 source tarball. Its SHA-512 matches the value pinned in the libVLC source tree at `contrib/src/ffmpeg/SHA512SUMS`. |

The libVLC archive contains the full VLC source tree used for the modified library, including the headers, plugins, and build system. The archives retain their upstream license texts and copyright notices. The libVLC core and the FFmpeg configuration used for this release are LGPL-2.1-or-later. Individual files and optional modules carry their respective licenses.

## Build information

Run `sha256sum -c SHA256SUMS` to verify the two archives. [build-linux.sh](./build-linux.sh) records the configure flags from the distributed Debian binaries. On a Debian 13 amd64 build host with the required development packages installed, run `bash build-linux.sh`. You can set `PREFIX` to choose an installation directory and `JOBS` to set the parallel build count. The script builds shared FFmpeg first and then configures VLC against it. Libraries requested through configure, including DVD support in this release, are external build dependencies.

[VideoLAN VLC upstream](https://code.videolan.org/videolan/vlc) · [FFmpeg 9.1 upstream archive](https://ffmpeg.org/releases/ffmpeg-9.1.tar.xz)
