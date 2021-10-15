From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.10.0 -> 0.11.0
Date: Fri, 15 Oct 2021 03:13:46 +0000
Message-ID: <136144.c943951570@nixpkgs.nixlore.dev>
In-Reply-To: <136144@nixpkgs.nixlore.dev>
References: <136144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136144#issuecomment-943951570
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136144` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_5_13.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

pre-existing

  1 package failed to build:

- linuxPackages_hardened.virtualbox (linuxPackages_5_10_hardened.virtualbox)

  52 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- collectd
- collectd-data
- cot (python39Packages.cot)
- diffoscope
- gnome.gnome-boxes
- libguestfs
- libvmi
- lima
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox
- linuxPackages_latest.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_zen.virtualbox
- open-watcom-bin
- out-of-tree
- python38Packages.cot
- python38Packages.guestfs
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qtemu
- qubes-core-vchan-xen
- remmina
- solo5
- spice-gtk
- usbredir
- vagrant
- virt-manager
- virt-manager-qt
- virt-viewer
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)
