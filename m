From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-specific/linux: replace name with pname&version
Date: Fri, 27 Aug 2021 18:40:09 +0000
Message-ID: <135921.c907398765@nixpkgs.nixlore.dev>
In-Reply-To: <135921@nixpkgs.nixlore.dev>
References: <135921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135921#issuecomment-907398765
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135921` at 3fba848a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  503 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- SDL_sixel
- acl2
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- airtame
- ams-lv2
- angelscript_2_22
- anybadge
- apfelgrid
- applgrid
- artyFX
- aspino
- asymptote
- autotrace
- avy
- beignet
- betaflight-configurator
- blastem
- bless
- boost155
- bootiso
- botan
- bud
- cargo-rr
- cassandra_2_1
- cassandra_2_2
- ccrtp
- cde
- celf
- checkinstall
- chefdk
- chez
- clang-sierraHack
- clang-sierraHack-stdenv
- clickhouse
- clmagma
- collectd
- collectd-data
- colmapWithCuda
- coreboot-utils
- cura_stable
- dcraw
- deeptools
- devede
- displaycal
- dtools
- dust
- dvd-slideshow
- easyeffects
- echidna
- efitools
- electron_3
- electron_4
- electron_5
- embree
- embree2
- emuflight-configurator
- eterm
- evilvte
- exodus
- facter
- ffmpeg-sixel
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- forge
- fscryptctl-experimental
- gb-backup
- git-dit
- gitin
- globalplatform
- globulation2
- glucose
- gmad
- gmtk
- gnome_mplayer
- gogoclient
- gopro
- gppcscconnectionplugin
- gpshell
- gpu-burn
- grass
- green-pdfviewer
- gsl_1
- gtkd
- gtmess
- gvpe
- hplipWithPlugin_3_16_11
- hplip_3_16_11
- idris2
- ima-evm-utils
- imapproxy
- impressive
- intecture-cli
- intel-compute-runtime
- intel-media-driver
- invoice2data
- ipsecTools
- isabelle
- jboss
- jfbpdf
- jfbview
- jonprl
- julia
- julia-lts
- julia_10
- k2pdfopt
- k3d
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgcrypt_1_5
- libgroove
- libnats-c
- librealsenseWithCuda
- libsixel
- libvirt_5_9_0
- libvmi
- limesurvey
- linuxKernel.packages.hardkernel_4_14.acpi_call
- linuxKernel.packages.hardkernel_4_14.akvcam
- linuxKernel.packages.hardkernel_4_14.anbox
- linuxKernel.packages.hardkernel_4_14.apfs
- linuxKernel.packages.hardkernel_4_14.batman_adv
- linuxKernel.packages.hardkernel_4_14.bcc
- linuxKernel.packages.hardkernel_4_14.can-isotp
- linuxKernel.packages.hardkernel_4_14.cryptodev
- linuxKernel.packages.hardkernel_4_14.ddcci-driver
- linuxKernel.packages.hardkernel_4_14.digimend
- linuxKernel.packages.hardkernel_4_14.dpdk-kmods
- linuxKernel.packages.hardkernel_4_14.ena
- linuxKernel.packages.hardkernel_4_14.evdi
- linuxKernel.packages.hardkernel_4_14.exfat-nofuse
- linuxKernel.packages.hardkernel_4_14.fwts-efi-runtime
- linuxKernel.packages.hardkernel_4_14.gcadapter-oc-kmod
- linuxKernel.packages.hardkernel_4_14.hid-nintendo
- linuxKernel.packages.hardkernel_4_14.jool
- linuxKernel.packages.hardkernel_4_14.lttng-modules
- linuxKernel.packages.hardkernel_4_14.mba6x_bl
- linuxKernel.packages.hardkernel_4_14.mbp2018-bridge-drv
- linuxKernel.packages.hardkernel_4_14.mwprocapture
- linuxKernel.packages.hardkernel_4_14.mxu11x0
- linuxKernel.packages.hardkernel_4_14.netatop
- linuxKernel.packages.hardkernel_4_14.openafs
- linuxKernel.packages.hardkernel_4_14.openafs_1_8
- linuxKernel.packages.hardkernel_4_14.openafs_1_9
- linuxKernel.packages.hardkernel_4_14.openrazer
- linuxKernel.packages.hardkernel_4_14.r8125
- linuxKernel.packages.hardkernel_4_14.r8168
- linuxKernel.packages.hardkernel_4_14.rtl8192eu
- linuxKernel.packages.hardkernel_4_14.rtl8723bs
- linuxKernel.packages.hardkernel_4_14.rtl8812au
- linuxKernel.packages.hardkernel_4_14.rtl8821ce
- linuxKernel.packages.hardkernel_4_14.rtl8821cu
- linuxKernel.packages.hardkernel_4_14.rtl88x2bu
- linuxKernel.packages.hardkernel_4_14.rtlwifi_new
- linuxKernel.packages.hardkernel_4_14.rtw88
- linuxKernel.packages.hardkernel_4_14.rtw89
- linuxKernel.packages.hardkernel_4_14.sch_cake
- linuxKernel.packages.hardkernel_4_14.systemtap
- linuxKernel.packages.hardkernel_4_14.tuxedo-keyboard
- linuxKernel.packages.hardkernel_4_14.v4l2loopback
- linuxKernel.packages.hardkernel_4_14.veikk-linux-driver
- linuxKernel.packages.hardkernel_4_14.vhba
- linuxKernel.packages.hardkernel_4_14.wireguard
- linuxKernel.packages.hardkernel_4_14.xmm7360-pci
- linuxKernel.packages.hardkernel_4_14.xpadneo
- linuxKernel.packages.hardkernel_4_14.zfs
- linuxKernel.packages.hardkernel_4_14.zfsStable
- linuxKernel.packages.hardkernel_4_14.zfsUnstable
- linuxKernel.packages.linux_testing_bcachefs.acpi_call
- linuxKernel.packages.linux_testing_bcachefs.akvcam
- linuxKernel.packages.linux_testing_bcachefs.anbox
- linuxKernel.packages.linux_testing_bcachefs.apfs
- linuxKernel.packages.linux_testing_bcachefs.batman_adv
- linuxKernel.packages.linux_testing_bcachefs.bcc
- linuxKernel.packages.linux_testing_bcachefs.can-isotp
- linuxKernel.packages.linux_testing_bcachefs.cryptodev
- linuxKernel.packages.linux_testing_bcachefs.ddcci-driver
- linuxKernel.packages.linux_testing_bcachefs.digimend
- linuxKernel.packages.linux_testing_bcachefs.dpdk-kmods
- linuxKernel.packages.linux_testing_bcachefs.ena
- linuxKernel.packages.linux_testing_bcachefs.evdi
- linuxKernel.packages.linux_testing_bcachefs.fwts-efi-runtime
- linuxKernel.packages.linux_testing_bcachefs.gcadapter-oc-kmod
- linuxKernel.packages.linux_testing_bcachefs.hid-nintendo
- linuxKernel.packages.linux_testing_bcachefs.jool
- linuxKernel.packages.linux_testing_bcachefs.lttng-modules
- linuxKernel.packages.linux_testing_bcachefs.mba6x_bl
- linuxKernel.packages.linux_testing_bcachefs.mbp2018-bridge-drv
- linuxKernel.packages.linux_testing_bcachefs.mwprocapture
- linuxKernel.packages.linux_testing_bcachefs.mxu11x0
- linuxKernel.packages.linux_testing_bcachefs.netatop
- linuxKernel.packages.linux_testing_bcachefs.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_testing_bcachefs.openafs
- linuxKernel.packages.linux_testing_bcachefs.openafs_1_8
- linuxKernel.packages.linux_testing_bcachefs.openafs_1_9
- linuxKernel.packages.linux_testing_bcachefs.openrazer
- linuxKernel.packages.linux_testing_bcachefs.r8125
- linuxKernel.packages.linux_testing_bcachefs.r8168
- linuxKernel.packages.linux_testing_bcachefs.rtl8192eu
- linuxKernel.packages.linux_testing_bcachefs.rtl8723bs
- linuxKernel.packages.linux_testing_bcachefs.rtl8812au
- linuxKernel.packages.linux_testing_bcachefs.rtl8821ce
- linuxKernel.packages.linux_testing_bcachefs.rtl8821cu
- linuxKernel.packages.linux_testing_bcachefs.rtl88x2bu
- linuxKernel.packages.linux_testing_bcachefs.rtlwifi_new
- linuxKernel.packages.linux_testing_bcachefs.rtw88
- linuxKernel.packages.linux_testing_bcachefs.rtw89
- linuxKernel.packages.linux_testing_bcachefs.sch_cake
- linuxKernel.packages.linux_testing_bcachefs.systemtap
- linuxKernel.packages.linux_testing_bcachefs.tuxedo-keyboard
- linuxKernel.packages.linux_testing_bcachefs.v4l2loopback
- linuxKernel.packages.linux_testing_bcachefs.veikk-linux-driver
- linuxKernel.packages.linux_testing_bcachefs.vhba
- linuxKernel.packages.linux_testing_bcachefs.xmm7360-pci
- linuxKernel.packages.linux_testing_bcachefs.xpadneo
- linuxKernel.packages.linux_testing_bcachefs.zfs
- linuxKernel.packages.linux_testing_bcachefs.zfsStable
- linuxKernel.packages.linux_testing_bcachefs.zfsUnstable
- linuxPackages_hardkernel_latest.acpi_call
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.anbox
- linuxPackages_hardkernel_latest.apfs
- linuxPackages_hardkernel_latest.batman_adv
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.can-isotp
- linuxPackages_hardkernel_latest.cryptodev
- linuxPackages_hardkernel_latest.ddcci-driver
- linuxPackages_hardkernel_latest.digimend
- linuxPackages_hardkernel_latest.dpdk-kmods
- linuxPackages_hardkernel_latest.ena
- linuxPackages_hardkernel_latest.evdi
- linuxPackages_hardkernel_latest.exfat-nofuse
- linuxPackages_hardkernel_latest.fwts-efi-runtime
- linuxPackages_hardkernel_latest.gcadapter-oc-kmod
- linuxPackages_hardkernel_latest.hid-nintendo
- linuxPackages_hardkernel_latest.jool
- linuxPackages_hardkernel_latest.lttng-modules
- linuxPackages_hardkernel_latest.mba6x_bl
- linuxPackages_hardkernel_latest.mbp2018-bridge-drv
- linuxPackages_hardkernel_latest.mwprocapture
- linuxPackages_hardkernel_latest.mxu11x0
- linuxPackages_hardkernel_latest.netatop
- linuxPackages_hardkernel_latest.openafs
- linuxPackages_hardkernel_latest.openafs_1_8
- linuxPackages_hardkernel_latest.openafs_1_9
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.r8125
- linuxPackages_hardkernel_latest.r8168
- linuxPackages_hardkernel_latest.rtl8192eu
- linuxPackages_hardkernel_latest.rtl8723bs
- linuxPackages_hardkernel_latest.rtl8812au
- linuxPackages_hardkernel_latest.rtl8821ce
- linuxPackages_hardkernel_latest.rtl8821cu
- linuxPackages_hardkernel_latest.rtl88x2bu
- linuxPackages_hardkernel_latest.rtlwifi_new
- linuxPackages_hardkernel_latest.rtw88
- linuxPackages_hardkernel_latest.rtw89
- linuxPackages_hardkernel_latest.sch_cake
- linuxPackages_hardkernel_latest.systemtap
- linuxPackages_hardkernel_latest.tuxedo-keyboard
- linuxPackages_hardkernel_latest.v4l2loopback
- linuxPackages_hardkernel_latest.veikk-linux-driver
- linuxPackages_hardkernel_latest.vhba
- linuxPackages_hardkernel_latest.wireguard
- linuxPackages_hardkernel_latest.xmm7360-pci
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_testing_bcachefs.acpi_call
- linuxPackages_testing_bcachefs.akvcam
- linuxPackages_testing_bcachefs.anbox
- linuxPackages_testing_bcachefs.apfs
- linuxPackages_testing_bcachefs.batman_adv
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.can-isotp
- linuxPackages_testing_bcachefs.cryptodev
- linuxPackages_testing_bcachefs.ddcci-driver
- linuxPackages_testing_bcachefs.digimend
- linuxPackages_testing_bcachefs.dpdk-kmods
- linuxPackages_testing_bcachefs.ena
- linuxPackages_testing_bcachefs.evdi
- linuxPackages_testing_bcachefs.fwts-efi-runtime
- linuxPackages_testing_bcachefs.gcadapter-oc-kmod
- linuxPackages_testing_bcachefs.hid-nintendo
- linuxPackages_testing_bcachefs.jool
- linuxPackages_testing_bcachefs.lttng-modules
- linuxPackages_testing_bcachefs.mba6x_bl
- linuxPackages_testing_bcachefs.mbp2018-bridge-drv
- linuxPackages_testing_bcachefs.mwprocapture
- linuxPackages_testing_bcachefs.mxu11x0
- linuxPackages_testing_bcachefs.netatop
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.openafs
- linuxPackages_testing_bcachefs.openafs_1_8
- linuxPackages_testing_bcachefs.openafs_1_9
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_testing_bcachefs.r8125
- linuxPackages_testing_bcachefs.r8168
- linuxPackages_testing_bcachefs.rtl8192eu
- linuxPackages_testing_bcachefs.rtl8723bs
- linuxPackages_testing_bcachefs.rtl8812au
- linuxPackages_testing_bcachefs.rtl8821ce
- linuxPackages_testing_bcachefs.rtl8821cu
- linuxPackages_testing_bcachefs.rtl88x2bu
- linuxPackages_testing_bcachefs.rtlwifi_new
- linuxPackages_testing_bcachefs.rtw88
- linuxPackages_testing_bcachefs.rtw89
- linuxPackages_testing_bcachefs.sch_cake
- linuxPackages_testing_bcachefs.systemtap
- linuxPackages_testing_bcachefs.tuxedo-keyboard
- linuxPackages_testing_bcachefs.v4l2loopback
- linuxPackages_testing_bcachefs.veikk-linux-driver
- linuxPackages_testing_bcachefs.vhba
- linuxPackages_testing_bcachefs.xmm7360-pci
- linuxPackages_testing_bcachefs.xpadneo
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable
- loxodo
- lucenepp
- luxcorerender
- magma
- mame
- meo
- metamorphose2
- microcodeIntel
- mpich
- mrxvt
- mupdf_1_17
- mvapich
- mysocketw
- neon_0_29
- nixui
- nrpl
- nvtop
- obs-studio-plugins.obs-ndi
- odpdown
- odroid-xu3-bootloader
- onedrive
- openems
- openimagedenoise
- openimagedenoise_1_2_x
- openrw
- openssh_gssapi
- openssh_hpn
- openssl_1_0_2
- opentsdb
- ovftool
- pcsxr
- pdfdiff
- pgadmin
- photoflow
- pig
- plover.stable
- poedit
- polipo
- polymake
- pony-stable
- processing
- proxytunnel
- pulp
- pulseeffects-legacy
- python38Packages.HTSeq
- python38Packages.anybadge
- python38Packages.bwapy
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
- python38Packages.mkl-service
- python38Packages.pycuda
- python38Packages.pygmt
- python38Packages.pymystem3
- python38Packages.pynvml
- python38Packages.pyrealsense2WithCuda
- python38Packages.pyscf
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
- python39Packages.anybadge
- python39Packages.bwapy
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
- python39Packages.mkl-service
- python39Packages.pycuda
- python39Packages.pygmt
- python39Packages.pymystem3
- python39Packages.pynvml
- python39Packages.pyrealsense2WithCuda
- python39Packages.pyscf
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
- rocm-opencl-icd
- rocm-opencl-runtime
- root5
- rund
- rxvt
- scribus
- secretscanner
- shellinabox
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
- swftools
- termplay
- thrift-0_10
- tilix
- tlaps
- torchat
- truecrack-cuda
- truvari
- twelf
- twinkle
- ucommon
- ucommon_openssl
- unetbootin
- unicap
- vbam
- vbetool
- vcs
- virtuoso
- virtuoso6
- volatility
- vp
- vtun
- wimlib
- winpdb
- woeusb
- wraith
- xfitter
- xorg.libAppleWM
- xpdf
- xsw
- yosys-bluespec
- zandronum
- zasm
- zgv

  34086 packages skipped due to time constraints:

- AMB-plugins
- AusweisApp2
- CHOWTapeModel
- CoinMP
- DisnixWebService
- EBTKS
- EmptyEpsilon
- FIL-plugins
- Fabric (python39Packages.Fabric)
- LAStools
- ...

  1 package built successfully:

- libidn2

  54 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sysfsutils/default.nix:20:5:
```
   |
20 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:31:5:
```
   |
31 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sysklogd/default.nix:28:5:
```
   |
28 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/bridge-utils/default.nix:13:5:
```
   |
13 |     ./autoconf-ar.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/pm-utils/default.nix:50:3:
```
   |
50 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/iotop/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/lsscsi/default.nix:16:3:
```
   |
16 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/mingetty/default.nix:19:5:
```
   |
19 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/numad/default.nix:26:5:
```
   |
26 |     license = licenses.lgpl21;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/dmidecode/default.nix:58:3:
```
   |
58 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/bridge-utils/default.nix:26:3:
```
   |
26 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sch_cake/default.nix:31:5:
```
   |
31 |     license = with licenses; [ bsd3 gpl2 ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/lksctp-tools/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/pm-utils/default.nix:53:5:
```
   |
53 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/sch_cake/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/os-specific/linux/opengl/xorg-sys/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/sysklogd/default.nix:12:15:
```
   |
12 |   patches = [ ./systemd.patch ./union-wait.patch ./fix-includes-for-musl.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:23:5:
```
   |
23 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/mxu11x0/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/tunctl/default.nix:21:5:
```
   |
21 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/acpid/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/tunctl/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/audit/default.nix:73:5:
```
   |
73 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/audit/default.nix:71:5:
```
   |
71 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:39:5:
```
   |
39 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/firmware/b43-firmware-cutter/default.nix:12:15:
```
   |
12 |   patches = [ ./no-root-install.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/mdadm/default.nix:12:15:
```
   |
12 |   patches = [ ./no-self-references.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/numad/default.nix:28:5:
```
   |
28 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:35:5:
```
   |
35 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/sysklogd/default.nix:12:50:
```
   |
12 |   patches = [ ./systemd.patch ./union-wait.patch ./fix-includes-for-musl.patch ];
   |                                                  ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sysfsutils/default.nix:20:5:
```
   |
20 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/tunctl/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/fxload/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/firmware/rtl8192su-firmware/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/firmware/b43-firmware-cutter/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/libvolume_id/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/mdadm/default.nix:48:5:
```
   |
48 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:19:5:
```
   |
19 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lksctp-tools/default.nix:15:5:
```
   |
15 |     license = with licenses; [ gpl2 lgpl21 ]; # library is lgpl21
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/numad/default.nix:15:5:
```
   |
15 |     ./numad-linker-flags.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/libvolume_id/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sysfsutils/default.nix:12:3:
```
   |
12 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:27:5:
```
   |
27 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lksctp-tools/default.nix:15:5:
```
   |
15 |     license = with licenses; [ gpl2 lgpl21 ]; # library is lgpl21
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix:12:15:
```
   |
12 |   patches = [ (fetchpatch {
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix:35:3:
```
   |
35 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/opengl/xorg-sys/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/mba6x_bl/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/mingetty/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/mkinitcpio-nfs-utils/default.nix:23:5:
```
   |
23 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lsscsi/default.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/fxload/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/sysklogd/default.nix:12:31:
```
   |
12 |   patches = [ ./systemd.patch ./union-wait.patch ./fix-includes-for-musl.patch ];
   |                               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sysklogd/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 135921` at 3fba848a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  320 packages marked as broken and skipped:

- SDL_sixel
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
- autotrace
- blastem
- botan
- cassandra_2_1
- cassandra_2_2
- ccrtp
- checkinstall
- clang-sierraHack
- clang-sierraHack-stdenv
- clickshare-csc1
- curaByDagoma
- cura_stable
- darwin.CF
- dcraw
- displaycal
- dvd-slideshow
- eagle7
- electron_3
- electron_4
- electron_5
- epsxe
- erlang_basho_R16B02
- eterm
- evilvte
- ffmpeg-sixel
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- fscryptctl-experimental
- git-dit
- gitin
- globalplatform
- gnash
- gogoclient
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- grass
- green-pdfviewer
- gtmess
- gvpe
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_16_11
- hplip_3_16_11
- ima-evm-utils
- imapproxy
- impressive
- intecture-cli
- invoice2data
- ipsecTools
- jboss
- jfbpdf
- jfbview
- julia
- julia-bin
- julia-lts
- julia-lts-bin
- julia_10
- julia_10-bin
- k2pdfopt
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgcrypt_1_5
- libgit2_0_27
- libgroove
- libnats-c
- libsixel
- libvirt_5_9_0
- limesurvey
- linuxKernel.packages.hardkernel_4_14.acpi_call
- linuxKernel.packages.hardkernel_4_14.akvcam
- linuxKernel.packages.hardkernel_4_14.amdgpu-pro
- linuxKernel.packages.hardkernel_4_14.anbox
- linuxKernel.packages.hardkernel_4_14.apfs
- linuxKernel.packages.hardkernel_4_14.asus-wmi-sensors
- linuxKernel.packages.hardkernel_4_14.batman_adv
- linuxKernel.packages.hardkernel_4_14.bbswitch
- linuxKernel.packages.hardkernel_4_14.bcc
- linuxKernel.packages.hardkernel_4_14.bpftrace
- linuxKernel.packages.hardkernel_4_14.broadcom_sta
- linuxKernel.packages.hardkernel_4_14.can-isotp
- linuxKernel.packages.hardkernel_4_14.chipsec
- linuxKernel.packages.hardkernel_4_14.cryptodev
- linuxKernel.packages.hardkernel_4_14.ddcci-driver
- linuxKernel.packages.hardkernel_4_14.digimend
- linuxKernel.packages.hardkernel_4_14.dpdk-kmods
- linuxKernel.packages.hardkernel_4_14.ena
- linuxKernel.packages.hardkernel_4_14.evdi
- linuxKernel.packages.hardkernel_4_14.exfat-nofuse
- linuxKernel.packages.hardkernel_4_14.facetimehd
- linuxKernel.packages.hardkernel_4_14.fwts-efi-runtime
- linuxKernel.packages.hardkernel_4_14.gcadapter-oc-kmod
- linuxKernel.packages.hardkernel_4_14.hid-nintendo
- linuxKernel.packages.hardkernel_4_14.isgx
- linuxKernel.packages.hardkernel_4_14.it87
- linuxKernel.packages.hardkernel_4_14.ixgbevf
- linuxKernel.packages.hardkernel_4_14.jool
- linuxKernel.packages.hardkernel_4_14.kvmfr
- linuxKernel.packages.hardkernel_4_14.lttng-modules
- linuxKernel.packages.hardkernel_4_14.mba6x_bl
- linuxKernel.packages.hardkernel_4_14.mbp2018-bridge-drv
- linuxKernel.packages.hardkernel_4_14.mwprocapture
- linuxKernel.packages.hardkernel_4_14.mxu11x0
- linuxKernel.packages.hardkernel_4_14.ndiswrapper
- linuxKernel.packages.hardkernel_4_14.netatop
- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy340
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy390
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.hardkernel_4_14.nvidiabl
- linuxKernel.packages.hardkernel_4_14.openafs
- linuxKernel.packages.hardkernel_4_14.openafs_1_8
- linuxKernel.packages.hardkernel_4_14.openafs_1_9
- linuxKernel.packages.hardkernel_4_14.openrazer
- linuxKernel.packages.hardkernel_4_14.phc-intel
- linuxKernel.packages.hardkernel_4_14.prl-tools
- linuxKernel.packages.hardkernel_4_14.r8125
- linuxKernel.packages.hardkernel_4_14.r8168
- linuxKernel.packages.hardkernel_4_14.rtl8188eus-aircrack
- linuxKernel.packages.hardkernel_4_14.rtl8192eu
- linuxKernel.packages.hardkernel_4_14.rtl8723bs
- linuxKernel.packages.hardkernel_4_14.rtl8812au
- linuxKernel.packages.hardkernel_4_14.rtl8814au
- linuxKernel.packages.hardkernel_4_14.rtl8821au
- linuxKernel.packages.hardkernel_4_14.rtl8821ce
- linuxKernel.packages.hardkernel_4_14.rtl8821cu
- linuxKernel.packages.hardkernel_4_14.rtl88x2bu
- linuxKernel.packages.hardkernel_4_14.rtl88xxau-aircrack
- linuxKernel.packages.hardkernel_4_14.rtlwifi_new
- linuxKernel.packages.hardkernel_4_14.rtw88
- linuxKernel.packages.hardkernel_4_14.rtw89
- linuxKernel.packages.hardkernel_4_14.sch_cake
- linuxKernel.packages.hardkernel_4_14.sysdig
- linuxKernel.packages.hardkernel_4_14.system76
- linuxKernel.packages.hardkernel_4_14.system76-acpi
- linuxKernel.packages.hardkernel_4_14.system76-io
- linuxKernel.packages.hardkernel_4_14.systemtap
- linuxKernel.packages.hardkernel_4_14.tbs
- linuxKernel.packages.hardkernel_4_14.tp_smapi
- linuxKernel.packages.hardkernel_4_14.tuxedo-keyboard
- linuxKernel.packages.hardkernel_4_14.v4l2loopback
- linuxKernel.packages.hardkernel_4_14.v86d
- linuxKernel.packages.hardkernel_4_14.veikk-linux-driver
- linuxKernel.packages.hardkernel_4_14.vendor-reset
- linuxKernel.packages.hardkernel_4_14.vhba
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxKernel.packages.hardkernel_4_14.virtualboxGuestAdditions
- linuxKernel.packages.hardkernel_4_14.wireguard
- linuxKernel.packages.hardkernel_4_14.xmm7360-pci
- linuxKernel.packages.hardkernel_4_14.xpadneo
- linuxKernel.packages.hardkernel_4_14.zenpower
- linuxKernel.packages.hardkernel_4_14.zfs
- linuxKernel.packages.hardkernel_4_14.zfsStable
- linuxKernel.packages.hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.acpi_call
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.amdgpu-pro
- linuxPackages_hardkernel_latest.anbox
- linuxPackages_hardkernel_latest.apfs
- linuxPackages_hardkernel_latest.asus-wmi-sensors
- linuxPackages_hardkernel_latest.batman_adv
- linuxPackages_hardkernel_latest.bbswitch
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_hardkernel_latest.broadcom_sta
- linuxPackages_hardkernel_latest.can-isotp
- linuxPackages_hardkernel_latest.chipsec
- linuxPackages_hardkernel_latest.cryptodev
- linuxPackages_hardkernel_latest.ddcci-driver
- linuxPackages_hardkernel_latest.digimend
- linuxPackages_hardkernel_latest.dpdk-kmods
- linuxPackages_hardkernel_latest.ena
- linuxPackages_hardkernel_latest.evdi
- linuxPackages_hardkernel_latest.exfat-nofuse
- linuxPackages_hardkernel_latest.facetimehd
- linuxPackages_hardkernel_latest.fwts-efi-runtime
- linuxPackages_hardkernel_latest.gcadapter-oc-kmod
- linuxPackages_hardkernel_latest.hid-nintendo
- linuxPackages_hardkernel_latest.isgx
- linuxPackages_hardkernel_latest.it87
- linuxPackages_hardkernel_latest.ixgbevf
- linuxPackages_hardkernel_latest.jool
- linuxPackages_hardkernel_latest.kvmfr
- linuxPackages_hardkernel_latest.lttng-modules
- linuxPackages_hardkernel_latest.mba6x_bl
- linuxPackages_hardkernel_latest.mbp2018-bridge-drv
- linuxPackages_hardkernel_latest.mwprocapture
- linuxPackages_hardkernel_latest.mxu11x0
- linuxPackages_hardkernel_latest.ndiswrapper
- linuxPackages_hardkernel_latest.netatop
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_legacy340
- linuxPackages_hardkernel_latest.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta
- linuxPackages_hardkernel_latest.nvidiabl
- linuxPackages_hardkernel_latest.openafs
- linuxPackages_hardkernel_latest.openafs_1_8
- linuxPackages_hardkernel_latest.openafs_1_9
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.phc-intel
- linuxPackages_hardkernel_latest.prl-tools
- linuxPackages_hardkernel_latest.r8125
- linuxPackages_hardkernel_latest.r8168
- linuxPackages_hardkernel_latest.rtl8188eus-aircrack
- linuxPackages_hardkernel_latest.rtl8192eu
- linuxPackages_hardkernel_latest.rtl8723bs
- linuxPackages_hardkernel_latest.rtl8812au
- linuxPackages_hardkernel_latest.rtl8814au
- linuxPackages_hardkernel_latest.rtl8821au
- linuxPackages_hardkernel_latest.rtl8821ce
- linuxPackages_hardkernel_latest.rtl8821cu
- linuxPackages_hardkernel_latest.rtl88x2bu
- linuxPackages_hardkernel_latest.rtl88xxau-aircrack
- linuxPackages_hardkernel_latest.rtlwifi_new
- linuxPackages_hardkernel_latest.rtw88
- linuxPackages_hardkernel_latest.rtw89
- linuxPackages_hardkernel_latest.sch_cake
- linuxPackages_hardkernel_latest.sysdig
- linuxPackages_hardkernel_latest.system76
- linuxPackages_hardkernel_latest.system76-acpi
- linuxPackages_hardkernel_latest.system76-io
- linuxPackages_hardkernel_latest.systemtap
- linuxPackages_hardkernel_latest.tbs
- linuxPackages_hardkernel_latest.tp_smapi
- linuxPackages_hardkernel_latest.tuxedo-keyboard
- linuxPackages_hardkernel_latest.v4l2loopback
- linuxPackages_hardkernel_latest.v86d
- linuxPackages_hardkernel_latest.veikk-linux-driver
- linuxPackages_hardkernel_latest.vendor-reset
- linuxPackages_hardkernel_latest.vhba
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.wireguard
- linuxPackages_hardkernel_latest.xmm7360-pci
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_hardkernel_latest.zenpower
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- loxodo
- metamorphose2
- mfcl8690cdwcupswrapper
- mrxvt
- mupdf_1_17
- mysocketw
- neon_0_29
- numatop
- obinskit
- odpdown
- odroid-xu3-bootloader
- openrw
- openssh_gssapi
- openssh_hpn
- openssl_1_0_2
- opentsdb
- oven-media-engine
- ovftool
- pbis-open
- pcsxr
- pdfdiff
- pgadmin
- pig
- plover.stable
- polipo
- proxytunnel
- riak
- ring-daemon
- rxvt
- scallion
- scribus
- scyther
- shellinabox
- sipwitch
- softether_4_25
- spark
- stepmania
- swftools
- termplay
- thrift-0_10
- torchat
- twinkle
- ucommon
- ucommon_openssl
- unicap
- unifi-video
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- virtuoso
- virtuoso6
- virtuoso7
- volatility
- vp
- vtun
- winpdb
- wraith
- xorg.libAppleWM
- xpdf
- xsw
- zgv

  38704 packages skipped due to time constraints:

- AMB-plugins
- AusweisApp2
- CHOWTapeModel
- CoinMP
- DisnixWebService
- EBTKS
- EmptyEpsilon
- FIL-plugins
- Fabric (python39Packages.Fabric)
- LAStools
- ...

  180 packages built successfully:

- _915resolution
- acpid
- acpitool
- afuse
- alsa-firmware
- audit
- b43FirmwareCutter
- bashInteractive
- bridge-utils
- cpufrequtils
- cryptsetup
- devmem2
- disk_indicator
- dmidecode
- docbook_xml_dtd_43
- docbook_xml_dtd_44
- dos2unix
- edac-utils
- epoxy
- fxload
- gi-docgen
- giflib
- gtk-doc (gnome2.gtkdoc)
- hd-idle
- ijs
- ioport
- iotop
- isocodes
- jpylyzer (python39Packages.jpylyzer)
- jujuutils
- kmod
- libcbor
- libfido2
- libkrb5
- libossp_uuid
- libusb1
- libuuid (util-linuxMinimal)
- libvdpau
- libvolume_id
- lksctp-tools
- lsb-release
- lsscsi
- luajitPackages.wrapLua
- lvm2
- mingetty
- mkinitcpio-nfs-utils
- numad
- openssh
- otpw
- pam_ccreds
- pam_krb5
- perf-tools
- perl534Packages.HTTPDate
- perl534Packages.MockConfig
- perl534Packages.ModuleManifest
- perl534Packages.TestDistManifest
- python38Packages.alabaster
- python38Packages.importlib-metadata
- python38Packages.more-itertools
- python38Packages.pluggy
- python38Packages.psutil
- python38Packages.py
- python38Packages.pycparser
- python38Packages.pygments
- python38Packages.pysocks
- python38Packages.python-dateutil
- python38Packages.setuptools-rust
- python38Packages.setuptools-scm
- python38Packages.sphinxcontrib-htmlhelp
- python38Packages.toml
- python38Packages.zipp
- python39Packages.Babel
- python39Packages.Mako
- python39Packages.alabaster
- python39Packages.apipkg
- python39Packages.argh
- python39Packages.astor
- python39Packages.async_generator
- python39Packages.atomicwrites
- python39Packages.automat
- python39Packages.backcall
- python39Packages.blinker
- python39Packages.bootstrapped-pip
- python39Packages.brotli
- python39Packages.certifi
- python39Packages.charset-normalizer
- python39Packages.click
- python39Packages.cloudpickle
- python39Packages.decorator
- python39Packages.django (python39Packages.django_2)
- python39Packages.execnet
- python39Packages.extras
- python39Packages.flake8
- python39Packages.flaky
- python39Packages.flit-core
- python39Packages.freezegun
- python39Packages.greenlet
- python39Packages.gunicorn
- python39Packages.hyperlink
- python39Packages.idna
- python39Packages.importlib-metadata
- python39Packages.intreehooks
- python39Packages.iso8601
- python39Packages.itsdangerous
- python39Packages.jinja2
- python39Packages.lazy-object-proxy
- python39Packages.libevdev
- python39Packages.markupsafe
- python39Packages.mccabe
- python39Packages.munkres
- python39Packages.outcome
- python39Packages.pathpy
- python39Packages.pep517
- python39Packages.pickleshare
- python39Packages.pipBuildHook
- python39Packages.pkgconfig
- python39Packages.pluggy
- python39Packages.psutil
- python39Packages.purl
- python39Packages.py
- python39Packages.py-cpuinfo
- python39Packages.pyasn1
- python39Packages.pyasn1-modules
- python39Packages.pydocstyle
- python39Packages.pygments
- python39Packages.pylama
- python39Packages.pytest (python39Packages.pytest_6)
- python39Packages.pytest-asyncio
- python39Packages.pytest-benchmark
- python39Packages.pytest-cov
- python39Packages.pytest-expect
- python39Packages.pytest-flake8
- python39Packages.pytest-forked
- python39Packages.pytest-freezegun
- python39Packages.pytest-mock
- python39Packages.pytest-runner
- python39Packages.pytest-subtests
- python39Packages.pytest-xdist
- python39Packages.pytest-xprocess
- python39Packages.pytestCheckHook
- python39Packages.python-dateutil
- python39Packages.pytoml
- python39Packages.ruamel-yaml (python39Packages.ruamel_yaml)
- python39Packages.setuptools-rust
- python39Packages.setuptools-scm
- python39Packages.simplejson
- python39Packages.smartypants
- python39Packages.sortedcontainers
- python39Packages.sphinxcontrib-htmlhelp
- python39Packages.sqlparse
- python39Packages.tappy
- python39Packages.termstyle
- python39Packages.testpath
- python39Packages.testscenarios
- python39Packages.testtools
- python39Packages.text-unidecode
- python39Packages.traitlets
- python39Packages.typing-extensions
- python39Packages.typogrify
- python39Packages.tzdata
- python39Packages.urllib3
- python39Packages.webencodings
- python39Packages.wheel
- python39Packages.wrapt
- python39Packages.zipp
- rtl8192su-firmware
- su
- sysfsutils
- sysklogd
- sysstat
- systemdMinimal
- tunctl
- unicode-emoji
- vulkan-headers
- xorg.libSM
- xorg.libX11
- xorg.libXfixes
- xorg.lndir
- xorg_sys_opengl
- xz

  61 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:23:5:
```
   |
23 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:31:5:
```
   |
31 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:39:5:
```
   |
39 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:27:5:
```
   |
27 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/mxu11x0/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/numad/default.nix:15:5:
```
   |
15 |     ./numad-linker-flags.patch
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/acpid/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'AC_FUNC_MALLOC' doesn't match anything in file 'configure.ac'
Near pkgs/os-specific/linux/acpid/default.nix:24:0:
```
   |
24 |     description = "A daemon for delivering ACPI events to userspace programs";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sysfsutils/default.nix:12:3:
```
   |
12 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:19:5:
```
   |
19 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/sysklogd/default.nix:12:50:
```
   |
12 |   patches = [ ./systemd.patch ./union-wait.patch ./fix-includes-for-musl.patch ];
   |                                                  ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/audit/default.nix:71:5:
```
   |
71 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/sysklogd/default.nix:12:31:
```
   |
12 |   patches = [ ./systemd.patch ./union-wait.patch ./fix-includes-for-musl.patch ];
   |                               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sysklogd/default.nix:28:5:
```
   |
28 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/lsscsi/default.nix:16:3:
```
   |
16 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/tunctl/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/bridge-utils/default.nix:13:5:
```
   |
13 |     ./autoconf-ar.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/fxload/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lsscsi/default.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/lksctp-tools/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/firmware/b43-firmware-cutter/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/os-specific/linux/opengl/xorg-sys/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/audit/default.nix:73:5:
```
   |
73 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/acpitool/default.nix:35:5:
```
   |
35 |     (acpitool-patch-051-4 {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/dmidecode/default.nix:58:3:
```
   |
58 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/tbs/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/libvolume_id/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file 'Makefile.in'
Near pkgs/os-specific/linux/lsscsi/default.nix:5:0:
```
  |
5 |   version = "0.32";
  | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/mingetty/default.nix:19:5:
```
   |
19 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/pm-utils/default.nix:50:3:
```
   |
50 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/tunctl/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/sysklogd/default.nix:12:15:
```
   |
12 |   patches = [ ./systemd.patch ./union-wait.patch ./fix-includes-for-musl.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/tunctl/default.nix:21:5:
```
   |
21 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/firmware/b43-firmware-cutter/default.nix:12:15:
```
   |
12 |   patches = [ ./no-root-install.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sysklogd/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/915resolution/default.nix:13:3:
```
   |
13 |   installPhase = "mkdir -p $out/sbin; cp 915resolution $out/sbin/";
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/libvolume_id/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/mdadm/default.nix:12:15:
```
   |
12 |   patches = [ ./no-self-references.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/iotop/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/os-specific/linux/915resolution/default.nix:12:3:
```
   |
12 |   patchPhase = "rm *.o";
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/fxload/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'AC_FUNC_REALLOC' doesn't match anything in file 'configure.ac'
Near pkgs/os-specific/linux/acpid/default.nix:24:0:
```
   |
24 |     description = "A daemon for delivering ACPI events to userspace programs";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/mkinitcpio-nfs-utils/default.nix:23:5:
```
   |
23 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/mdadm/default.nix:48:5:
```
   |
48 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/firmware/rtl8192su-firmware/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/opengl/xorg-sys/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sch_cake/default.nix:31:5:
```
   |
31 |     license = with licenses; [ bsd3 gpl2 ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/sch_cake/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix:12:15:
```
   |
12 |   patches = [ (fetchpatch {
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/numad/default.nix:28:5:
```
   |
28 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/915resolution/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/bridge-utils/default.nix:26:3:
```
   |
26 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/numad/default.nix:26:5:
```
   |
26 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sysfsutils/default.nix:20:5:
```
   |
20 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix:35:3:
```
   |
35 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/pm-utils/default.nix:53:5:
```
   |
53 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/mba6x_bl/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/sysfsutils/default.nix:20:5:
```
   |
20 |     license = with lib.licenses; [ gpl2 lgpl21 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lksctp-tools/default.nix:15:5:
```
   |
15 |     license = with licenses; [ gpl2 lgpl21 ]; # library is lgpl21
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/mingetty/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lksctp-tools/default.nix:15:5:
```
   |
15 |     license = with licenses; [ gpl2 lgpl21 ]; # library is lgpl21
   |     ^
```
