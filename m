From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] kbd: update search-paths.patch
Date: Sat, 24 Jul 2021 06:42:41 +0000
Message-ID: <131214.c886009058@nixpkgs.nixlore.dev>
In-Reply-To: <131214@nixpkgs.nixlore.dev>
References: <131214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131214#issuecomment-886009058
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131214` at b9d9d290 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  148 packages marked as broken and skipped:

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
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- docear
- dockbarx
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
- git-dit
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
- ib-controller
- ib-tws
- impressive
- intecture-cli
- invoice2data
- javacard-devkit
- jboss
- jre8Plugin
- jrePlugin
- k2pdfopt
- keyfinder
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
- openssh_gssapi
- openssh_hpn
- opentsdb
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
- oven-media-engine
- pcsxr
- pdfdiff
- pdfread
- pgadmin
- pig
- plover.stable
- processing
- riak
- ring-daemon
- scribus
- scyther
- shellinabox
- spark
- sqldeveloper
- staruml
- stepmania
- swift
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
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf
- xsw
- zgv

  6 packages failed to build:

- tracker <https://gist.github.com/39a03aeead5f6179155ba8c993ee420e> (gnome.tracker)
- linuxPackages_5_12.amdgpu-pro <https://gist.github.com/2820e509c18973b33b6267aec84bb208>
- linuxPackages_5_4.amdgpu-pro <https://gist.github.com/be44372b4d739390d739fd2984745a32>
- linuxPackages_hardened.amdgpu-pro <https://gist.github.com/e4789604d068cfd0cf6b334512f90e7c>
- linuxPackages_latest_hardened.amdgpu-pro <https://gist.github.com/4ccc500d483e25bb75f089bb51ab4073>
- linuxPackages_xanmod.amdgpu-pro <https://gist.github.com/98842e68a3cbd89915c5aad8d72d3c4b>

  18123 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- ...

  27 packages built successfully:

- at-spi2-atk
- at-spi2-core
- avahi
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dysnomia
- libgudev (gnome.libgudev)
- kbd
- libfido2
- libinput
- libjack2
- libudev0-shim
- libusb1
- libwacom
- lvm2
- media-player-info
- openssh
- procps
- ps (unixtools.ps)
- python38Packages.dbus-python
- python38Packages.pyudev
- udev (systemd)
- systemdMinimal
- wrapGAppsNoGuiHook

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/kbd/default.nix:33:5:
```
   |
33 |     ./search-paths.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131214` at b9d9d290 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  236 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- airtame
- ams-lv2
- artyFX
- asymptote
- attract-mode
- autotrace
- betaflight-configurator
- blastem
- bless
- bud
- cargo-rr
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- cura_stable
- deeptools
- devede
- displaycal
- docear
- dockbarx
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- embree
- embree2
- evilvte
- exodus
- facter
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- firestarter
- flamerobin
- forge
- gb-backup
- git-dit
- gitin
- globalplatform
- globulation2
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
- go_1_14
- gogoclient
- gopro
- gppcscconnectionplugin
- gpshell
- grass
- green-pdfviewer
- gtkd
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- hydrus
- ib-controller
- ib-tws
- impressive
- intecture-cli
- intel-compute-runtime
- invoice2data
- isabelle
- jboss
- jre8Plugin
- jrePlugin
- k2pdfopt
- k3d
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- libvirt_5_9_0
- libvmi
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_testing_bcachefs.akvcam
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_testing_bcachefs.xpadneo
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable
- loxodo
- luxcorerender
- magma
- mame
- meo
- metamorphose2
- mpich
- natron
- nixui
- nomad_0_12
- nvtop
- obs-ndi
- ocropus
- odpdown
- onedrive
- openems
- openrw
- openssh_gssapi
- openssh_hpn
- opentsdb
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
- pcsxr
- pdfdiff
- pgadmin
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
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.foxdot
- python38Packages.ignite
- python38Packages.pycuda
- python38Packages.pygmt
- python38Packages.pynvml
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.ignite
- python39Packages.pycuda
- python39Packages.pygmt
- python39Packages.pynvml
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.pytorchWithCuda
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- ring-daemon
- scribus
- secretscanner
- shellinabox
- shotgun
- sonic-pi
- spark
- split2flac
- spotifywm
- spring
- springLobby
- stepmania
- swift
- termplay
- tilix
- tlaps
- torchat
- truvari
- tvheadend
- twinkle
- unetbootin
- unicap
- vbam
- vcs
- vp
- wimlib
- winpdb
- wt
- wt3
- wt4
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf
- xsw
- yosys-bluespec
- zandronum
- zgv

  16325 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- ...

  27 packages built successfully:

- at-spi2-atk
- at-spi2-core
- avahi
- beefi
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dysnomia
- libgudev (gnome.libgudev)
- tracker (gnome.tracker)
- inxi
- kbd
- libfido2
- libinput
- libjack2
- libusb1
- libwacom
- lvm2
- media-player-info
- openssh
- procps
- ps (unixtools.ps)
- python38Packages.pyudev
- udev (systemd)
- systemdMinimal
