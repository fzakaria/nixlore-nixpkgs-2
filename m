From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.3.5 -> 2.3.6
Date: Sat, 29 May 2021 15:28:52 +0000
Message-ID: <124867.c850851554@nixpkgs.nixlore.dev>
In-Reply-To: <124867@nixpkgs.nixlore.dev>
References: <124867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124867#issuecomment-850851554
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124867` at 6ded8b9c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  132 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- airtame
- attract-mode
- autotrace
- blastem
- capture
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- dr14_tmeter
- dvd-slideshow
- eagle7
- electron_3
- electron_4
- electron_5
- epsxe
- erlang_basho_R16B02
- evilvte
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- gitin
- globalplatform
- gnash
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- go_1_14
- gogoclient
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- grass
- green-pdfviewer
- gvisor
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- hydrus
- impressive
- invoice2data
- jboss
- k2pdfopt
- keyfinder
- kops_1_16
- kops_1_17
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.amdgpu-pro
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.amdgpu-pro
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.prl-tools
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- loxodo
- metamorphose2
- mfcl8690cdwcupswrapper
- natron
- nomad_0_12
- obinskit
- ocropus
- odpdown
- openrw
- opentsdb
- oven-media-engine
- pcsxr
- pdfdiff
- pdfread
- pgadmin
- pig
- plover.stable
- riak
- ring-daemon
- scribus
- scyther
- spark
- staruml
- stepmania
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- winpdb
- xpdf
- xsw
- yaxg
- zgv

  9129 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- OVMF-CSM
- ...

  60 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_ttf
- SDL_image
- SDL_ttf
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- at-spi2-atk
- at-spi2-core
- avahi
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dnsmasq
- dysnomia
- fluidsynth
- gnome.gnome-session-ctl
- gtk3 (gnome.gtk ,gtk3-x11)
- libgudev (gnome.libgudev)
- libsecret (gnome.libsecret)
- tracker (gnome.tracker)
- gnome2.GConf
- gnome2.gnome_vfs
- gssdp
- gupnp
- gupnp-igd
- hexdump (unixtools.hexdump)
- libatasmart
- libinput
- libjack2
- libmanette
- libmbim
- libpulseaudio (libpulseaudio-vanilla)
- libudev0-shim
- libwacom
- media-player-info
- mount (unixtools.mount)
- nixos-container
- openal (openalSoft)
- openconnect (openconnect_gnutls)
- pcsclite
- perl532Packages.NetDBus
- pmutils
- polkit
- postgresql (postgresql_11)
- procps
- python38Packages.dbus-python
- python38Packages.pyudev
- qrencode
- segger-ozone
- stoken
- udev (systemd)
- umount (unixtools.umount)
- util-linux (util-linuxCurses)
- wrapGAppsHook
- wrapGAppsNoGuiHook

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/cryptsetup/default.nix:42:5:
```
   |
42 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/cryptsetup/default.nix:43:5:
```
   |
43 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
