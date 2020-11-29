From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] zfs 0.8.5
Date: Sun, 29 Nov 2020 08:34:08 +0000
Message-ID: <105238.r540458046@nixpkgs.nixlore.dev>
In-Reply-To: <105238@nixpkgs.nixlore.dev>
References: <105238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105238#pullrequestreview-540458046
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 105238 [1](https://github.com/Mic92/nixpkgs-review)  6 packages marked as broken and skipped:

- bareos
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- virt-manager-qt    1 package blacklisted:

- tests.nixos-functions.nixosTest-test    68 packages built:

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
- libvirt
- libvirt-glib
- libvirt_5_9_0
- libvmi
- linuxPackages-libre.zfs (linuxPackages-libre.zfsStable)
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages_5_4.zfs ,linuxPackages_5_4.zfsStable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable)
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable)
- linuxPackages_5_8.zfs (linuxPackages_5_8.zfsStable)
- linuxPackages_5_9.zfs (linuxPackages_5_9.zfsStable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable)
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable)
- linuxPackages_latest-libre.zfs (linuxPackages_latest-libre.zfsStable)
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable)
- linuxPackages_latest_xen_dom0.zfs (linuxPackages_latest_xen_dom0.zfsStable)
- linuxPackages_latest_xen_dom0_hardened.zfs (linuxPackages_latest_xen_dom0_hardened.zfsStable)
- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable)
- linuxPackages_xen_dom0.zfs (linuxPackages_xen_dom0.zfsStable)
- linuxPackages_xen_dom0_hardened.zfs (linuxPackages_xen_dom0_hardened.zfsStable)
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable)
- minikube
- minishift
- nixops
- nixopsUnstable
- nixops_1_6_1
- os-prober
- perl530Packages.SysVirt
- perl532Packages.SysVirt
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
- virt-top
- virt-viewer
- virtlyst
- zfs (zfsStable)
- zfsUnstable
- zfstools

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
