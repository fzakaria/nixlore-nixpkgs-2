From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: 7.2 -> 7.3, update drivedb to latest
Date: Thu, 23 Jun 2022 04:47:17 +0000
Message-ID: <178676.c1163923478@nixpkgs.nixlore.dev>
In-Reply-To: <178676@nixpkgs.nixlore.dev>
References: <178676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178676#issuecomment-1163923478
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_18.zfs
- linuxKernel.packages.linux_5_18.zfsUnstable
- linuxKernel.packages.linux_5_18_hardened.zfs
- linuxKernel.packages.linux_5_18_hardened.zfsUnstable
- linuxKernel.packages.linux_latest_libre.zfs
- linuxKernel.packages.linux_latest_libre.zfsUnstable
- linuxKernel.packages.linux_xanmod_latest.zfs
- linuxKernel.packages.linux_xanmod_latest.zfsUnstable
- linuxKernel.packages.linux_zen.zfs
- linuxKernel.packages.linux_zen.zfsUnstable

  2 packages failed to build:

- linuxKernel.packages.linux_testing_bcachefs.zfs (linuxKernel.packages.linux_testing_bcachefs.zfsUnstable)
- nixops_unstable

  62 packages built:

- appvm
- ceph
- ceph-client
- ceph-csi
- collectd
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome.gnome-boxes
- gnomeExtensions.freon
- gsmartcontrol
- libceph
- libguestfs
- libguestfs-with-appliance
- libvirt
- libvirt-glib
- linuxKernel.packages.linux_4_14.zfs (linuxKernel.packages.linux_4_14.zfsUnstable)
- linuxKernel.packages.linux_4_14_hardened.zfs (linuxKernel.packages.linux_4_14_hardened.zfsUnstable)
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfsUnstable)
- linuxKernel.packages.linux_4_19_hardened.zfs (linuxKernel.packages.linux_4_19_hardened.zfsUnstable)
- linuxKernel.packages.linux_4_9.zfs (linuxKernel.packages.linux_4_9.zfsUnstable)
- linuxKernel.packages.linux_5_10.zfs (linuxKernel.packages.linux_5_10.zfsUnstable)
- linuxKernel.packages.linux_5_10_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_15.zfs (linuxKernel.packages.linux_5_15.zfsUnstable)
- linuxKernel.packages.linux_hardened.zfs (linuxKernel.packages.linux_5_15_hardened.zfs ,linuxKernel.packages.linux_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_17.zfs (linuxKernel.packages.linux_5_17.zfsUnstable)
- linuxKernel.packages.linux_5_17_hardened.zfs (linuxKernel.packages.linux_5_17_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfsUnstable)
- linuxKernel.packages.linux_5_4_hardened.zfs (linuxKernel.packages.linux_5_4_hardened.zfsUnstable)
- linuxKernel.packages.linux_libre.zfs (linuxKernel.packages.linux_libre.zfsUnstable)
- linuxKernel.packages.linux_lqx.zfs (linuxKernel.packages.linux_lqx.zfsUnstable)
- linuxKernel.packages.linux_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfsUnstable)
- minikube
- minishift
- ocamlPackages.ocaml_libvirt
- partition-manager
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python310Packages.guestfs
- python310Packages.libvirt
- python310Packages.pysmart
- python39Packages.guestfs
- python39Packages.libvirt
- python39Packages.pysmart
- qemu_full
- rubyPackages.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- samba4Full
- sanoid
- smartmontools
- tlp
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst
- zfs (zfsUnstable)
- zfstools
- zpool-auto-expand-partitions
