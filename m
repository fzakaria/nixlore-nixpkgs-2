From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] gd: 2.3.0 -> 2.3.2, add patch for partial CVE-2021-40812 fix
Date: Thu, 23 Sep 2021 21:22:44 +0000
Message-ID: <139225.c926171584@nixpkgs.nixlore.dev>
In-Reply-To: <139225@nixpkgs.nixlore.dev>
References: <139225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139225#issuecomment-926171584
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139225` at f303ebf5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  142 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- airtame
- asymptote
- attract-mode
- autotrace
- betaflight-configurator
- blastem
- bless
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- cura_stable
- deeptools
- devede
- displaycal
- dockbarx
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- exodus
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- flamerobin
- forge
- gmtk
- gnome_mplayer
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- gopro
- grass
- gtkd
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- hydrus
- impressive
- intel-compute-runtime
- intel-media-driver
- invoice2data
- isabelle
- jboss
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_testing_bcachefs.akvcam
- loxodo
- luxcorerender
- mame
- metamorphose2
- natron
- obs-ndi
- odpdown
- openems
- openrw
- opentsdb
- pcsxr
- pdfdiff
- photoflow
- pig
- plover.stable
- poedit
- polymake
- processing
- pulseeffects-legacy
- pulseeffects-pw
- python38Packages.HTSeq
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.foxdot
- python38Packages.ignite
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.streamz
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- ring-daemon
- rocm-opencl-icd
- rocm-opencl-runtime
- sonic-pi
- spark
- spotifywm
- spring
- springLobby
- stepmania
- termplay
- tilix
- tlaps
- torchat
- tvheadend
- twinkle
- unicap
- vbam
- vcs
- winpdb
- wt
- wt3
- wt4
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf

  4750 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- R
- SDL2_gfx
- SDL2_image
- SDL2_mixer
- SDL2_net
- SDL2_ttf
- SDL_gpu
- ...

  33 packages built successfully:

- SDL2
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- chromaprint
- ffmpeg (ffmpeg_4)
- gd
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-desktop (gnome.gnome_desktop)
- gtk3 (gnome.gtk ,gtk3-x11)
- gssdp
- gst_all_1.gst-libav
- gst_all_1.gst-plugins-base
- gst_all_1.gst-plugins-ugly
- gtkspell3
- gupnp
- gupnp-igd
- lcov
- libnice
- libproxy
- libva
- libva-minimal
- libxkbcommon (libxkbcommon_8)
- networkmanager
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- pantheon.granite
- perl532Packages.GD
- qrencode
- stoken
- vulkan-loader
- wayland-protocols
- wayland-scanner

--------

Result of `nixpkgs-review pr 139225` at f303ebf5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  88 packages marked as broken and skipped:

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
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- dockbarx
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- epsxe
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- gnash
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- googleearth-pro
- grass
- gvisor
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- hydrus
- impressive
- invoice2data
- jboss
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.virtualbox
- loxodo
- metamorphose2
- natron
- obinskit
- odpdown
- openrw
- opentsdb
- oven-media-engine
- pcsxr
- pdfdiff
- pig
- plover.stable
- ring-daemon
- scyther
- spark
- stepmania
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- winpdb
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf

  5639 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- SDL2_gfx
- SDL2_image
- SDL2_mixer
- SDL2_net
- SDL2_ttf
- ...

  38 packages built successfully:

- SDL2
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- chromaprint
- ffmpeg (ffmpeg_4)
- gd
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-desktop (gnome.gnome_desktop)
- gtk3 (gnome.gtk ,gtk3-x11)
- gssdp
- gst_all_1.gst-libav
- gst_all_1.gst-plugins-base
- gst_all_1.gst-plugins-ugly
- gtkspell3
- gupnp
- gupnp-igd
- lcov
- liberation_ttf (liberation_ttf_v2)
- libnice
- libproxy
- libva
- libva-minimal
- libxkbcommon (libxkbcommon_8)
- networkmanager
- openconnect (openconnect_gnutls)
- pantheon.elementary-icon-theme
- perl532Packages.GD
- php74Extensions.gd
- python38Packages.fonttools
- python38Packages.matplotlib
- qrencode
- stoken
- vulkan-loader
- wayland-protocols
- wayland-scanner
- wrapGAppsHook

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gd/default.nix:26:5:
```
   |
26 |     (fetchpatch {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gd/default.nix:49:3:
```
   |
49 |   meta = with lib; {
   |   ^
```
