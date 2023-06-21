From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_LibreSSL:_3.6.2_=E2=86=92_3.6.3,_3.7.2_?= =?utf-8?q?=E2=86=92_3.7.3?=
Date: Wed, 21 Jun 2023 10:01:19 +0000
Message-ID: <238831.c1600550810@nixpkgs.nixlore.dev>
In-Reply-To: <238831@nixpkgs.nixlore.dev>
References: <238831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238831#issuecomment-1600550810
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238831` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_latest.prl-tools

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build:

- linuxPackages_testing_bcachefs.prl-tools (linuxKernel.packages.linux_testing_bcachefs.prl-tools)

  61 packages built:

- acme-client
- catgirl
- citra-canary
- citra-nightly
- compactor
- disnix
- disnixos
- dydisnix
- dysnomia
- geomyidae
- gmid
- hydra_unstable
- kamid
- libressl (libressl_3_7)
- libressl.bin (libressl_3_7.bin)
- libressl.dev (libressl_3_7.dev)
- libressl.man (libressl_3_7.man)
- netcat (libressl.nc ,netcat.bin ,netcat.dev ,netcat.man ,netcat.nc)
- libressl_3_6
- libressl_3_6.bin
- libressl_3_6.dev
- libressl_3_6.man
- libressl_3_6.nc
- linuxKernel.packages.linux_4_14.prl-tools
- linuxPackages_4_14_hardened.prl-tools (linuxKernel.packages.linux_4_14_hardened.prl-tools)
- linuxKernel.packages.linux_4_19.prl-tools
- linuxPackages_4_19_hardened.prl-tools (linuxKernel.packages.linux_4_19_hardened.prl-tools)
- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxPackages_5_4_hardened.prl-tools (linuxKernel.packages.linux_5_4_hardened.prl-tools)
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_1.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_1_hardened.prl-tools)
- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_3.prl-tools)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools ,linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)
- lldap
- mydumper
- mydumper.doc
- mydumper.man
- notemap
- openntpd (openntpd_nixos)
- opensmtpd
- perseus-cli
- pounce
- restream
- sacc
- telescope
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- tinystatus
- twa
- wasm-pack
- waynergy
