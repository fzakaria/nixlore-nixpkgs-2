From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nVidia Updates
Date: Fri, 17 Dec 2021 03:00:11 +0000
Message-ID: <150978.c996396313@nixpkgs.nixlore.dev>
In-Reply-To: <150978@nixpkgs.nixlore.dev>
References: <150978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150978#issuecomment-996396313
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 150978` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy470
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_legacy470

  44 packages failed to build:

- bumblebee
- geekbench
- gl-gsync-demo
- gwe
- linuxKernel.packages.linux_4_14.nvidia_x11
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy470
- linuxPackages_4_14_hardened.nvidia_x11 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11)
- linuxPackages_4_14_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11)
- linuxPackages_4_19_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_4_4.nvidia_x11
- linuxKernel.packages.linux_4_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy470
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11)
- linuxPackages.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy470)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_10_hardened.nvidia_x11)
- linuxPackages_hardened.nvidia_x11_legacy470 (linuxPackages_5_10_hardened.nvidia_x11_legacy470)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11)
- linuxPackages_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15.nvidia_x11_legacy470)
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11)
- linuxPackages_5_15_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxPackages_5_4_hardened.nvidia_x11 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11)
- linuxPackages_5_4_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11)
- linuxPackages_latest-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11)
- linuxPackages-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_libre.nvidia_x11_legacy470)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11)
- linuxPackages_lqx.nvidia_x11_legacy470 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy470)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11)
- linuxPackages_xanmod.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11)
- linuxPackages_zen.nvidia_x11_legacy470 (linuxKernel.packages.linux_zen.nvidia_x11_legacy470)
- mangohud
- nvfancontrol
- primus
- psensor
- xpraWithNvenc

  1 package built:

- linuxKernel.packages.linux_4_9.nvidia_x11
