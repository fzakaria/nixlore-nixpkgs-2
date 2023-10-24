From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Tue, 24 Oct 2023 16:26:37 +0000
Message-ID: <249947.c1777595996@nixpkgs.nixlore.dev>
In-Reply-To: <249947@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#issuecomment-1777595996
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249947` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- redpanda-server

  13 packages failed to build:

- krita
- linuxKernel.packages.linux_4_19_hardened.sysdig
- linuxKernel.packages.linux_5_4_hardened.sysdig
- mir
- mir.dev
- mir.doc
- miriway
- olive-editor
- osl
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-opencl
- xfitter

  80 packages built:

- ashuffle
- blender
- blender-hip
- brise
- calamares
- calamares-nixos
- contour
- contour.terminfo
- coreboot-configurator
- d-seams
- dcgm
- ebpf-verifier
- emacsPackages.rime
- embree
- embree2
- facter
- fcitx5-rime
- huggle
- ibus-engines.rime
- interception-tools
- ip2unix
- jami
- librime
- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxKernel.packages.linux_5_10_hardened.sysdig
- linuxKernel.packages.linux_5_15.sysdig
- linuxKernel.packages.linux_5_15_hardened.sysdig
- linuxKernel.packages.linux_5_4.sysdig
- linuxKernel.packages.linux_6_1.sysdig
- linuxKernel.packages.linux_hardened.sysdig (linuxKernel.packages.linux_6_1_hardened.sysdig)
- linuxKernel.packages.linux_6_5.sysdig
- linuxKernel.packages.linux_6_5_hardened.sysdig
- linuxKernel.packages.linux_latest_libre.sysdig
- linuxKernel.packages.linux_libre.sysdig
- linuxKernel.packages.linux_lqx.sysdig
- linuxKernel.packages.linux_testing_bcachefs.sysdig
- linuxKernel.packages.linux_xanmod.sysdig
- linuxKernel.packages.linux_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_stable.sysdig)
- linuxKernel.packages.linux_zen.sysdig
- lomiri.deviceinfo
- lomiri.deviceinfo.bin
- lomiri.deviceinfo.dev
- luaformatter
- micromamba
- mongodb (mongodb-6_0)
- mongodb-4_4
- mongodb-5_0
- nnpdf (python311Packages.nnpdf)
- opencolorio
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openloco
- openmw
- openmw-tes3mp
- openxcom
- pdns
- portmod
- portmod.dist
- prometheus-dcgm-exporter
- python310Packages.nnpdf
- python310Packages.validphys2
- python310Packages.validphys2.dist
- validphys2 (python311Packages.validphys2)
- validphys2.dist (python311Packages.validphys2.dist)
- qdmr
- qtcreator
- rime-data
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sysdig
- thinkfan
- timeloop
- torrenttools
- way-displays
- yaml-cpp
