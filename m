From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: 0.10.3 -> 0.10.4
Date: Sun, 22 Jan 2023 00:55:38 +0000
Message-ID: <210239.c1399368966@nixpkgs.nixlore.dev>
In-Reply-To: <210239@nixpkgs.nixlore.dev>
References: <210239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210239#issuecomment-1399368966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 210239` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- aqemu
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  4 packages failed to build:

- cot (python310Packages.cot)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- python39Packages.cot
- solo5

  45 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- colima
- crosvm
- diffoscope
- gnome.gnome-boxes
- guestfs-tools
- libguestfs
- lima
- linuxKernel.packages.linux_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_15.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_6_0.virtualbox
- linuxKernel.packages.linux_6_0_hardened.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_1.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python310Packages.guestfs
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qtemu
- quickemu
- vagrant
- virglrenderer
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- zpool-auto-expand-partitions
