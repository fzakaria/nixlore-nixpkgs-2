From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_470.63.01_=E2=86=92_470.74?=
Date: Tue, 21 Sep 2021 11:12:22 +0000
Message-ID: <138773.c923878913@nixpkgs.nixlore.dev>
In-Reply-To: <138773@nixpkgs.nixlore.dev>
References: <138773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138773#issuecomment-923878913
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138773` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.linux_latest_libre.nvidia_x11
- linuxKernel.packages.linux_libre.nvidia_x11
- linuxPackages-libre.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_latest-libre.nvidia_x11

  4 packages failed to build:

- gwe
- python38Packages.TheanoWithCuda
- python39Packages.TheanoWithCuda
- xpraWithNvenc

  23 packages built:

- bumblebee
- geekbench
- linuxKernel.packages.linux_4_14.nvidia_x11
- linuxPackages_4_14_hardened.nvidia_x11 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11)
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11)
- linuxKernel.packages.linux_4_4.nvidia_x11
- linuxKernel.packages.linux_4_9.nvidia_x11
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_10_hardened.nvidia_x11)
- linuxKernel.packages.linux_5_13.nvidia_x11
- linuxPackages_5_13_hardened.nvidia_x11 (linuxKernel.packages.linux_5_13_hardened.nvidia_x11)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_5_14.nvidia_x11)
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxPackages_5_4_hardened.nvidia_x11 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11)
- mangohud
- nvfancontrol
- primus
- psensor
