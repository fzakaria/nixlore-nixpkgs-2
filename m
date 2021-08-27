From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Fri, 27 Aug 2021 10:30:42 +0000
Message-ID: <135877.c907101552@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-907101552
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135877` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

  7 packages failed to build:

- diffoscope
- libguestfs
- libguestfs-with-appliance
- nixos-install-tools
- python38Packages.guestfs
- python39Packages.guestfs
- vagrant

  42 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python39Packages.cot)
- gnome.gnome-boxes
- kvm (qemu_kvm)
- lima
- linuxPackages.virtualbox
- linuxPackages_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_hardened.virtualbox (linuxPackages_5_10_hardened.virtualbox)
- linuxPackages_5_13.virtualbox
- linuxPackages_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_zen.virtualbox
- ocamlPackages.mirage-bootvar-xen
- ocamlPackages.mirage-net-xen
- ocamlPackages.mirage-xen
- ocamlPackages.netchannel
- ocamlPackages.ocaml-freestanding
- open-watcom-bin
- out-of-tree
- python38Packages.cot
- qemu
- qemu-utils
- qemu_full
- qemu_test
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qtemu
- solo5
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
