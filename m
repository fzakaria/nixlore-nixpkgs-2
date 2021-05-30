From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-20.09] lz4: patch CVE-2021-3520 and null pointer dereference
Date: Sun, 30 May 2021 17:42:48 +0000
Message-ID: <124975.c851035541@nixpkgs.nixlore.dev>
In-Reply-To: <124975@nixpkgs.nixlore.dev>
References: <124975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124975#issuecomment-851035541
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124975` at fe0a80d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  279 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- acoustidFingerprinter
- alephone
- ams-lv2
- anki
- ankisyncd
- apfelgrid
- applgrid
- arrow-cpp
- artyFX
- asymptote
- autotrace
- bareos
- betaflight-configurator
- betterlockscreen
- biboumi
- blastem
- bless
- bomi
- bookworm
- bud
- cassandra_2_1
- cassandra_2_2
- clickhouse
- cmus
- colmapWithCuda
- couchdb
- cuter
- deeptools
- devede
- dtools
- electron_3
- electron_4
- electron_5
- embree2
- erlangR18
- erlangR19
- evilvte
- exodus
- facter
- ffmpeg_2
- ffmpeg_2_8
- firestarter
- forge
- freicoin
- gitAndTools.git-dit
- gitAndTools.gitin
- globalplatform
- globulation2
- gmtk
- gnome3.gnome-boxes
- gnome_mplayer
- gnustep.back
- gnustep.base
- gnustep.gorm
- gnustep.gui
- gnustep.gworkspace
- gnustep.projectcenter
- gnustep.system_preferences
- gogoclient
- gogs
- gopro
- gppcscconnectionplugin
- gpshell
- green-pdfviewer
- gtkd
- guitone
- hal-hardware-analyzer
- haskellPackages.haskell-snake
- haskellPackages.mplayer-spot
- haskellPackages.nyx-game
- haskellPackages.piyo
- haskellPackages.sbv
- hopper
- i3lock-fancy
- intecture-cli
- intel-compute-runtime
- invoice2data
- isabelle
- jboss
- k2pdfopt
- k3d
- k9copy
- kea
- keyfinder
- kino
- kiwix
- kst
- lfe_1_2
- libav
- libav_0_8
- libav_11
- libav_12
- libguestfs
- libvirt_5_9_0
- libvmi
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages.oci-seccomp-bpf-hook
- linuxPackages_5_10.oci-seccomp-bpf-hook
- linuxPackages_5_11.oci-seccomp-bpf-hook
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_latest-libre.oci-seccomp-bpf-hook
- linuxPackages_latest.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_xen_dom0.oci-seccomp-bpf-hook
- linuxPackages_latest_xen_dom0_hardened.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_testing_bcachefs.xpadneo
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable
- linuxPackages_xen_dom0.oci-seccomp-bpf-hook
- linuxPackages_xen_dom0_hardened.oci-seccomp-bpf-hook
- linuxPackages_zen.oci-seccomp-bpf-hook
- luxcorerender
- lxd
- magma
- mailpile
- mame
- meo
- mnemosyne
- modem-manager-gui
- neopg
- nixui
- nomad_0_11
- obs-linuxbrowser
- obs-ndi
- onedrive
- openssh_gssapi
- openssh_hpn
- opentsdb
- openvpn-auth-ldap
- pcsxr
- pdfdiff
- pgadmin
- pig
- poedit
- polymake
- processing
- pulseeffects
- python27Packages.fipy
- python27Packages.foundationdb51
- python27Packages.foundationdb52
- python27Packages.foundationdb60
- python27Packages.foundationdb61
- python27Packages.foxdot
- python27Packages.guestfs
- python27Packages.libvirt
- python37Packages.HTSeq
- python37Packages.caffe
- python37Packages.cnvkit
- python37Packages.dask-gateway
- python37Packages.dask-jobqueue
- python37Packages.dask-ml
- python37Packages.dask-mpi
- python37Packages.dask-xgboost
- python37Packages.datashader
- python37Packages.dcmstack
- python37Packages.dicom2nifti
- python37Packages.dipy
- python37Packages.fipy
- python37Packages.foundationdb51
- python37Packages.foundationdb52
- python37Packages.foundationdb60
- python37Packages.foundationdb61
- python37Packages.foxdot
- python37Packages.google_cloud_bigquery
- python37Packages.guestfs
- python37Packages.heudiconv
- python37Packages.ibis-framework
- python37Packages.ignite
- python37Packages.intake
- python37Packages.kmapper
- python37Packages.nilearn
- python37Packages.nipy
- python37Packages.nipype
- python37Packages.nitime
- python37Packages.optuna
- python37Packages.pyarrow
- python37Packages.pybids
- python37Packages.pycuda
- python37Packages.pynvml
- python37Packages.pytorchWithCuda
- python37Packages.scikit-tda
- python37Packages.slither-analyzer
- python37Packages.streamz
- python37Packages.stumpy
- python38Packages.HTSeq
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.dicom2nifti
- python38Packages.dipy
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.foxdot
- python38Packages.google_cloud_bigquery
- python38Packages.guestfs
- python38Packages.ignite
- python38Packages.intake
- python38Packages.kmapper
- python38Packages.nilearn
- python38Packages.nipy
- python38Packages.nipype
- python38Packages.pyarrow
- python38Packages.pybids
- python38Packages.pycuda
- python38Packages.pynvml
- python38Packages.pytorchWithCuda
- python38Packages.scikit-tda
- python38Packages.slither-analyzer
- python38Packages.streamz
- python38Packages.stumpy
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qemu_xen_4_8
- qemu_xen_4_8-light
- qlandkartegt
- qubes-core-vchan-xen
- root5
- shellinabox
- shotgun
- slither-analyzer
- sogo
- solc
- sonic-pi
- sope
- spark
- split2flac
- spotifywm
- spring
- springLobby
- stepmania
- swift
- teleprompter
- termplay
- thunderbird-68
- thunderbird-bin-68
- tilix
- tlaps
- tlp
- twinkle
- unar
- unetbootin
- unicap
- vagrant
- vapoursynth-editor
- vbam
- vp
- wimlib
- xfitter
- xpdf
- xsw
- yaws
- zandronum
- zgv
- zz

  1 package failed to build:

- bitkeeper <https://gist.github.com/15a6ce3c50756547ffb81877edf22d11>

  7098 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- MMA
- OVMF
- OVMF-secureBoot
- R
- SDL2_gfx
- SDL2_image
- SDL2_mixer
- ...

  57 packages built successfully:

- SDL
- SDL2
- at-spi2-atk
- at-spi2-core
- avahi
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome3.dconf ,xfce.dconf)
- dnsmasq
- dysnomia
- fluidsynth
- gnome2.GConf
- gtk3 (gnome3.gtk ,gtk3-x11)
- libgudev (gnome3.libgudev)
- libsecret (gnome3.libsecret)
- gnupg (gnupg22)
- gssdp
- gupnp
- gupnp-igd
- gusb
- hidapi
- inxi
- iputils
- libatasmart
- libdc1394
- libfido2
- libinput
- libjack2
- libmbim
- libnice
- libpulseaudio (libpulseaudio-vanilla)
- libqmi
- libudev0-shim
- libusb-compat-0_1
- libusb1
- libwacom
- lvm2
- lz4
- media-player-info
- molly-guard
- openal (openalSoft)
- openconnect (openconnect_gnutls)
- openssh
- pcsclite
- polkit
- postgresql (postgresql_11)
- procps
- ps (unixtools.ps)
- python27Packages.pyudev
- python38Packages.dbus-python
- python38Packages.keyring
- python38Packages.pyudev
- python38Packages.systemd
- stoken
- udev (systemd)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/compression/lz4/default.nix:60:3:
```
   |
60 |   meta = with stdenv.lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124975` at fe0a80d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  112 packages marked as broken and skipped:

- acoustidFingerprinter
- adobe-reader
- alephone
- arrow-cpp
- autotrace
- bomi
- brackets
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- cmus
- couchdb
- cuter
- eagle7
- electron_3
- electron_4
- electron_5
- epsxe
- erlangR18
- erlangR19
- erlang_basho_R16B02
- evilvte
- ffmpeg_2
- ffmpeg_2_8
- gitAndTools.git-dit
- gitAndTools.gitin
- globalplatform
- gnash
- gogoclient
- gogs
- gppcscconnectionplugin
- gpshell
- green-pdfviewer
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hyper-haskell
- intecture-cli
- invoice2data
- jboss
- k2pdfopt
- k9copy
- keyfinder
- kino
- kiwix
- lfe_1_2
- libav
- libav_0_8
- libav_11
- libav_12
- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.amdgpu-pro
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.amdgpu-pro
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.prl-tools
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- mailpile
- mfcl8690cdwcupswrapper
- nomad_0_11
- obinskit
- openssh_gssapi
- openssh_hpn
- opentsdb
- pcsxr
- pdfdiff
- pgadmin
- pig
- python27Packages.libvirt
- python37Packages.google_cloud_bigquery
- python37Packages.ibis-framework
- python37Packages.intake
- python37Packages.pyarrow
- python38Packages.google_cloud_bigquery
- python38Packages.intake
- python38Packages.pyarrow
- rambox-pro
- riak
- riak-cs
- shellinabox
- spark
- stanchion
- staruml
- stepmania
- swift
- teleprompter
- termplay
- thunderbird-68
- thunderbird-bin-68
- twinkle
- ultrastardx
- unicap
- vdrPlugins.markad
- vdrPlugins.xineliboutput
- vp
- xpdf
- xsw
- yaws
- zgv

  6 packages failed to build:

- hipchat <https://gist.github.com/1e5cc30f972f115d07958a304697cecf>
- linuxPackages_4_19.amdgpu-pro <https://gist.github.com/8c8051b3ab875efc6428725a4ee1bc0e>
- linuxPackages_4_4.amdgpu-pro <https://gist.github.com/41ab961d2c9a1f7660db011d649c4c5e>
- linuxPackages_4_9.amdgpu-pro <https://gist.github.com/603979374e25c865d22df683f0584bad>
- linuxPackages_latest_xen_dom0.amdgpu-pro <https://gist.github.com/c9b3f358024441f4e11b38e423e15b33>
- linuxPackages_latest_xen_dom0_hardened.amdgpu-pro <https://gist.github.com/fc1bdfed461578ed00ec3ab817b7b29f>

  8607 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Literate
- MMA
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- SDL2_gfx
- ...

  61 packages built successfully:

- SDL
- SDL2
- SDL_image
- SDL_ttf
- at-spi2-atk
- at-spi2-core
- avahi
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome3.dconf ,xfce.dconf)
- dnsmasq
- dysnomia
- fluidsynth
- gnome2.GConf
- gnome2.gnome_vfs
- gtk3 (gnome3.gtk ,gtk3-x11)
- libgudev (gnome3.libgudev)
- libsecret (gnome3.libsecret)
- go (go_1_15)
- go-md2man
- govers
- gssdp
- gupnp
- gupnp-igd
- hidapi
- inxi
- iputils
- libatasmart
- libdc1394
- libfido2
- libinput
- libjack2
- libmbim
- libpulseaudio (libpulseaudio-vanilla)
- libudev0-shim
- libusb-compat-0_1
- libusb1
- libwacom
- lvm2
- lz4
- media-player-info
- molly-guard
- openal (openalSoft)
- openconnect (openconnect_gnutls)
- openssh
- packr
- pcsclite
- perl532Packages.NetDBus
- polkit
- postgresql (postgresql_11)
- procps
- ps (unixtools.ps)
- python38Packages.dbus-python
- python38Packages.keyring
- python38Packages.pyudev
- stoken
- udev (systemd)
- usbredir
- xdg_utils

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/compression/lz4/default.nix:60:3:
```
   |
60 |   meta = with stdenv.lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
