From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Thu, 27 Aug 2020 07:50:59 +0000
Message-ID: <96432.c681721914@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-681721914
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 96432` [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:
- linuxPackages_hardkernel_4_14.zfs

- linuxPackages_hardkernel_4_14.zfsStable

- linuxPackages_hardkernel_4_14.zfsUnstable

- linuxPackages_hardkernel_latest.zfs

- linuxPackages_hardkernel_latest.zfsStable

- linuxPackages_hardkernel_latest.zfsUnstable

  1 package blacklisted:
- tests.nixos-functions.nixosTest-test

  13 packages failed to build:
- bareos

- deepin.dde-api

- deepin.dde-control-center

- deepin.dde-daemon

- deepin.dde-dock

- deepin.dde-file-manager

- deepin.dde-kwin

- deepin.dde-launcher

- deepin.dde-session-ui

- deepin.deepin-desktop-base

- deepin.deepin-desktop-schemas

- deepin.deepin-wallpapers

- deepin.startdde

  87 packages built:
- ceph (ceph-dev)

- ceph-client

- collectd

- collectd-data

- docker-machine-kvm

- docker-machine-kvm2

- easysnap

- gnome3.gnome-boxes

- grub2 (grub2_full)

- grub2_efi

- grub2_pvgrub_image

- grub2_xen

- haskellPackages.libvirt-hs

- haskellPackages.libzfs

- libceph

- libguestfs

- libguestfs-with-appliance

- libvirt

- libvirt-glib

- libvirt_5_9_0

- libvmi

- linuxPackages-libre.zfs (linuxPackages-libre.zfsStable)

- linuxPackages-libre.zfsUnstable

- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages_5_4.zfs ,linuxPackages_5_4.zfsStable)

- linuxPackages.zfsUnstable (linuxPackages_5_4.zfsUnstable)

- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)

- linuxPackages_4_14.zfsUnstable

- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)

- linuxPackages_4_19.zfsUnstable

- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable)

- linuxPackages_4_4.zfsUnstable

- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable)

- linuxPackages_4_9.zfsUnstable

- linuxPackages_5_7.zfs (linuxPackages_5_7.zfsStable)

- linuxPackages_5_7.zfsUnstable

- linuxPackages_5_8.zfs (linuxPackages_5_8.zfsStable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable)

- linuxPackages_5_8.zfsUnstable (linuxPackages_latest.zfsUnstable)

- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable)

- linuxPackages_hardened.zfsUnstable

- linuxPackages_latest-libre.zfs (linuxPackages_latest-libre.zfsStable)

- linuxPackages_latest-libre.zfsUnstable

- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable)

- linuxPackages_latest_hardened.zfsUnstable

- linuxPackages_latest_xen_dom0.zfs (linuxPackages_latest_xen_dom0.zfsStable)

- linuxPackages_latest_xen_dom0.zfsUnstable

- linuxPackages_latest_xen_dom0_hardened.zfs (linuxPackages_latest_xen_dom0_hardened.zfsStable)

- linuxPackages_latest_xen_dom0_hardened.zfsUnstable

- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable)

- linuxPackages_testing_bcachefs.zfsUnstable

- linuxPackages_xen_dom0.zfs (linuxPackages_xen_dom0.zfsStable)

- linuxPackages_xen_dom0.zfsUnstable

- linuxPackages_xen_dom0_hardened.zfs (linuxPackages_xen_dom0_hardened.zfsStable)

- linuxPackages_xen_dom0_hardened.zfsUnstable

- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable)

- linuxPackages_zen.zfsUnstable

- minikube

- minishift

- nixops

- nixopsUnstable

- nixops_1_6_1

- os-prober

- perl528Packages.SysVirt

- perl530Packages.SysVirt

- python27Packages.guestfs

- python27Packages.libvirt

- python37Packages.guestfs

- python37Packages.libvirt

- python38Packages.guestfs

- python38Packages.libvirt

- rubyPackages.ruby-libvirt (rubyPackages_2_6.ruby-libvirt)

- rubyPackages_2_5.ruby-libvirt

- rubyPackages_2_7.ruby-libvirt

- sambaFull (samba4Full)

- sanoid

- terraform-full

- terraform-providers.libvirt

- terraform_0_11-full

- terragrunt

- vagrant

- virt-manager

- virt-manager-qt

- virt-top

- virt-viewer

- virtlyst

- zfs (zfsStable)

- zfsUnstable

- zfstools
