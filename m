From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs: 2.1.0 -> 2.1.1
Date: Thu, 16 Sep 2021 19:14:07 +0000
Message-ID: <138168.c921176306@nixpkgs.nixlore.dev>
In-Reply-To: <138168@nixpkgs.nixlore.dev>
References: <138168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138168#issuecomment-921176306
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138168` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- bareos
- linuxKernel.packages.linux_latest_libre.zfs
- linuxKernel.packages.linux_latest_libre.zfsUnstable
- linuxKernel.packages.linux_libre.zfs
- linuxKernel.packages.linux_libre.zfsUnstable

  12 packages failed to build:

- ceph
- ceph-client
- ceph-csi
- libceph
- linuxKernel.packages.linux_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfs)
- linuxKernel.packages.linux_hardened.zfsUnstable (linuxKernel.packages.linux_5_10_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_13_hardened.zfs
- linuxKernel.packages.linux_5_13_hardened.zfsUnstable
- linuxKernel.packages.linux_5_4_hardened.zfs
- linuxKernel.packages.linux_5_4_hardened.zfsUnstable
- qemu_full
- samba4Full

  66 packages built:

- collectd
- collectd-data
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome.gnome-boxes
- libguestfs
- libguestfs-with-appliance
- libvirt
- libvirt-glib
- libvmi
- linuxKernel.packages.linux_4_14.zfs
- linuxKernel.packages.linux_4_14.zfsUnstable
- linuxKernel.packages.linux_4_14_hardened.zfs
- linuxKernel.packages.linux_4_14_hardened.zfsUnstable
- linuxKernel.packages.linux_4_19.zfs
- linuxKernel.packages.linux_4_19.zfsUnstable
- linuxKernel.packages.linux_4_19_hardened.zfs
- linuxKernel.packages.linux_4_19_hardened.zfsUnstable
- linuxKernel.packages.linux_4_4.zfs
- linuxKernel.packages.linux_4_4.zfsUnstable
- linuxKernel.packages.linux_4_9.zfs
- linuxKernel.packages.linux_4_9.zfsUnstable
- linuxKernel.packages.linux_5_10.zfs
- linuxKernel.packages.linux_5_10.zfsUnstable
- linuxKernel.packages.linux_5_13.zfs
- linuxKernel.packages.linux_5_13.zfsUnstable
- linuxKernel.packages.linux_5_14.zfs
- linuxKernel.packages.linux_5_14.zfsUnstable
- linuxKernel.packages.linux_5_4.zfs
- linuxKernel.packages.linux_5_4.zfsUnstable
- linuxKernel.packages.linux_lqx.zfs
- linuxKernel.packages.linux_lqx.zfsUnstable
- linuxKernel.packages.linux_testing_bcachefs.zfs
- linuxKernel.packages.linux_testing_bcachefs.zfsUnstable
- linuxKernel.packages.linux_xanmod.zfs
- linuxKernel.packages.linux_xanmod.zfsUnstable
- linuxKernel.packages.linux_zen.zfs
- linuxKernel.packages.linux_zen.zfsUnstable
- minikube
- minishift
- nixopsUnstable
- ocamlPackages.ocaml_libvirt
- partition-manager
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- rubyPackages.ruby-libvirt
- rubyPackages_2_6.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- sanoid
- terraform-full
- terraform-provider-libvirt (terraform-providers.libvirt)
- vagrant
- virtmanager (virt-manager)
- virtmanager-qt (virt-manager-qt)
- virt-top
- virtviewer (virt-viewer)
- virtlyst
- zfs
- zfsUnstable
- zfstools
