From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] spice: 0.14.2 -> 0.15.0
Date: Sat, 19 Jun 2021 15:47:23 +0000
Message-ID: <127446.c864422915@nixpkgs.nixlore.dev>
In-Reply-To: <127446@nixpkgs.nixlore.dev>
References: <127446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127446#issuecomment-864422915
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127446` at 62f81827 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  1 package skipped due to time constraints:

- qemu_full

  19 packages built successfully:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- multibootusb
- out-of-tree
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qtemu
- solo5
- spice
- vagrant
- x11spice

--------

Result of `nixpkgs-review pr 127446` at 62f81827 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  18 packages skipped due to time constraints:

- aqemu
- cloud-init
- diffoscope
- linuxPackages-libre.virtualbox
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_5_12.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_latest-libre.virtualbox
- multibootusb
- out-of-tree
- qemu_full
- ...

  25 packages built successfully:

- alpine-make-vm-image
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_zen.virtualbox
- open-watcom-bin
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- solo5
- spice
- virtualboxHardened
- x11spice
