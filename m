From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_LibreSSL:_3.5.3_=E2=86=92_3.5.4,_3.6.1_?= =?utf-8?q?=E2=86=92_3.6.2?=
Date: Tue, 21 Feb 2023 14:53:59 +0000
Message-ID: <216202.c1438622557@nixpkgs.nixlore.dev>
In-Reply-To: <216202@nixpkgs.nixlore.dev>
References: <216202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216202#issuecomment-1438622557
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216202` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- foundationdb
- foundationdb51
- foundationdb52
- foundationdb60
- foundationdb61
- libressl_3_4
- linuxKernel.packages.hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_latest.prl-tools
- python310Packages.foundationdb51
- python310Packages.foundationdb52
- python310Packages.foundationdb60
- python310Packages.foundationdb61
- python311Packages.foundationdb51
- python311Packages.foundationdb52
- python311Packages.foundationdb60
- python311Packages.foundationdb61

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build:

- linuxPackages_testing_bcachefs.prl-tools (linuxKernel.packages.linux_testing_bcachefs.prl-tools)

  51 packages built:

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
- libressl (libressl_3_6)
- libressl_3_5
- linuxKernel.packages.linux_4_14.prl-tools
- linuxPackages_4_14_hardened.prl-tools (linuxKernel.packages.linux_4_14_hardened.prl-tools)
- linuxKernel.packages.linux_4_19.prl-tools
- linuxPackages_4_19_hardened.prl-tools (linuxKernel.packages.linux_4_19_hardened.prl-tools)
- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxPackages.prl-tools (linuxKernel.packages.linux_5_15.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools ,linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)
- linuxPackages_latest.prl-tools
- lispPackages.nyxt
- mydumper
- netcat
- notemap
- nyxt
- openntpd (openntpd_nixos)
- opensmtpd
- ovftool
- perseus-cli
- pounce
- restream
- sacc
- telescope
- tests.testers.nixosTest-example
- tinystatus
- twa
- wasm-pack
- waynergy
