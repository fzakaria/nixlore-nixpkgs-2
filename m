From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] defaultPkgConfigPackages: generate assignments from meta.pkgConfigModule entries
Date: Sat, 18 Feb 2023 16:42:52 +0000
Message-ID: <216488.c1435713903@nixpkgs.nixlore.dev>
In-Reply-To: <216488@nixpkgs.nixlore.dev>
References: <216488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216488#issuecomment-1435713903
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing `meta.pkgConfigModule` entries:

- [ ] `SDL2`: `sdl2`
- [ ] `file`: `libmagic`
- [ ] `gsasl`: `libgsasl`
- [ ] `libidn`: `libidn`
- [ ] `libjpeg`: `libjpeg` `libturbojpeg`
- [ ] `libmnl`: `libmnl`
- [ ] `libnotify`: `libnotify`
- [ ] `libossp_uuid`: `uuid`
- [ ] `libpcap`: `libpcap`
- [ ] `libpng`: `libpng`
- [ ] `libpulseaudio`: `libpulse` `libpulse-simple`
- [ ] `libsass`: `libsass`
- [ ] `libsndfile`: `sndfile`
- [ ] `libsodium`: `libsodium`
- [ ] `libsoup`: `libsoup-gnome-2.4`
- [ ] `libssh2`: `libssh2`
- [ ] `libstatgrab`: `libstatgrab`
- [ ] `libtensorflow`: `tensorflow`
- [ ] `libxkbcommon`: `xkbcommon`
- [ ] `libxml2`: `libxml-2.0`
- [ ] `libyaml`: `yaml-0.1`
- [ ] `lksctp-tools`: `libsctp`
- [ ] `net_snmp`: `netsnmp`
- [ ] `nix`: `nix-cmd` `nix-expr` `nix-main` `nix-store`
- [ ] `openblasCompat`: `openblas`
- [ ] `openmpi`: `ompi` `ompi-c` `ompi-cxx` `ompi-f77` `ompi-f90` `ompi-fort` `orte`
- [ ] `pango`: `pangocairo`
- [ ] `pcre`: `libpcre`
- [ ] `pcre2`: `libpcre2-16` `libpcre2-32` `libpcre2-8` `libpcre2-posix`
- [ ] `poppler_gi`: `poppler-glib`
- [ ] `postgresql`: `libecpg` `libecpg_compat` `libpgtypes` `libpq`
- [ ] `python3`: `python`
- [ ] `qrencode`: `libqrencode`
- [ ] `qt5.qtdeclarative`: `Qt5Qml` `Qt5QmlModels` `Qt5Quick` `Qt5QuickTest` `Qt5QuickWidgets`
- [ ] `rtl-sdr`: `librtlsdr`
- [ ] `ruby_2_7`: `ruby-2.7`
- [ ] `ruby_3_0`: `ruby-3.0`
- [ ] `ruby_3_1`: `ruby-3.1`
- [ ] `secp256k1`: `libsecp256k1`
- [ ] `sqlite`: `sqlite3`
- [ ] `systemd`: `libsystemd` `libudev`
- [ ] `taglib`: `taglib` `taglib_c`
- [ ] `tdlib`: `tdjson`
- [ ] `unixODBC`: `odbc`
- [ ] `vte`: `vte-2.91`
- [ ] `wayland`: `wayland-scanner`
- [ ] `xercesc`: `xerces-c`
- [ ] `xorg.libX11`: `x11`
- [ ] `xorg.libXScrnSaver`: `xscrnsaver`
- [ ] `xorg.libXau`: `xau`
- [ ] `xorg.libXcursor`: `xcursor`
- [ ] `xorg.libXext`: `xext`
- [ ] `xorg.libXft`: `xft`
- [ ] `xorg.libXi`: `xi`
- [ ] `xorg.libXinerama`: `xinerama`
- [ ] `xorg.libXpm`: `xpm`
- [ ] `xorg.libXrandr`: `xrandr`
- [ ] `xorg.libXrender`: `xrender`
- [ ] `xorg.libXtst`: `xtst`
- [ ] `xorg.libXxf86vm`: `xxf86vm`
- [ ] `xz`: `liblzma`
- [ ] `zeromq`: `libzmq`
