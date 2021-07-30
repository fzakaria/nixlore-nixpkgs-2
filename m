From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: convert to pname + version, format, cleanup
Date: Fri, 30 Jul 2021 14:30:08 +0000
Message-ID: <132072.c889931970@nixpkgs.nixlore.dev>
In-Reply-To: <132072@nixpkgs.nixlore.dev>
References: <132072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132072#issuecomment-889931970
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132072` at 419a0f39 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  231 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- airtame
- ams-lv2
- artyFX
- asymptote
- autotrace
- betaflight-configurator
- blastem
- bless
- bootiso
- bud
- cargo-rr
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- cura_stable
- deeptools
- devede
- displaycal
- dvd-slideshow
- easyeffects
- electron_3
- electron_4
- electron_5
- emuflight-configurator
- evilvte
- exodus
- facter
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- firestarter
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
- gpu-burn
- grass
- green-pdfviewer
- gtkd
- haskellPackages.hevm
- hplipWithPlugin_3_16_11
- hplip_3_16_11
- impressive
- intecture-cli
- invoice2data
- isabelle
- jboss
- k2pdfopt
- k3d
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- librealsenseWithCuda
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
- mvapich
- natron
- nixui
- nomad_0_12
- nvtop
- obs-studio-plugins.obs-ndi
- ocropus
- odpdown
- onedrive
- openems
- openrw
- opentsdb
- pcsxr
- pdfdiff
- pgadmin
- photoflow
- pig
- plover.stable
- poedit
- polymake
- processing
- pulp
- pulseeffects-legacy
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
- python38Packages.pyrealsense2WithCuda
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.pythonnet
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.datashader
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
- python39Packages.pyrealsense2WithCuda
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.pythonnet
- python39Packages.pytorchWithCuda
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.tensorflowWithCuda
- python39Packages.textacy
- python39Packages.thinc
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- ring-daemon
- scribus
- secretscanner
- shotgun
- sipwitch
- siril
- sonic-pi
- spark
- split2flac
- spotifywm
- spring
- springLobby
- stepmania
- termplay
- tilix
- tlaps
- torchat
- truecrack-cuda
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
- woeusb
- xpdf
- xsw
- yosys-bluespec
- zandronum
- zgv

  17250 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python39Packages.Fabric)
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- ...

  13 packages built successfully:

- cacert
- cargo
- cobalt
- djvulibre
- dprint
- librsvg (gnome.librsvg)
- iconnamingutils
- nvfancontrol
- perl532Packages.IOSocketSSL
- perl532Packages.MozillaCA
- perl534Packages.MozillaCA
- s3rs
- swayr

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/data/misc/cacert/default.nix:49:3:
```
   |
49 |   buildPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `nss`.
Near pkgs/data/misc/cacert/default.nix:4:3:
```
  |
4 | , nss
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/misc/cacert/default.nix:59:3:
```
   |
59 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/data/misc/cacert/default.nix:38:3:
```
   |
38 |   configurePhase = ''
   |   ^
```
