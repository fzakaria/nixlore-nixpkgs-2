From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs*: bump
Date: Sat, 03 Jul 2021 01:09:04 +0000
Message-ID: <129026.c873320938@nixpkgs.nixlore.dev>
In-Reply-To: <129026@nixpkgs.nixlore.dev>
References: <129026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129026#issuecomment-873320938
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129026` at 6f1b155d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable

  41 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- collectd
- collectd-data
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- ...

  19 packages built successfully:

- easysnap
- haskellPackages.libzfs
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable ,linuxPackages_5_10.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable ,linuxPackages_4_14.zfsUnstable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable ,linuxPackages_4_19.zfsUnstable)
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable ,linuxPackages_4_9.zfsUnstable)
- linuxPackages_5_12.zfs (linuxPackages_5_12.zfsStable ,linuxPackages_5_12.zfsUnstable)
- linuxPackages_5_13.zfs (linuxPackages_5_13.zfsStable ,linuxPackages_5_13.zfsUnstable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest.zfsUnstable)
- linuxPackages_5_4.zfs (linuxPackages_5_4.zfsStable ,linuxPackages_5_4.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable ,linuxPackages_latest_hardened.zfsUnstable)
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable ,linuxPackages_testing_bcachefs.zfsUnstable)
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
- partition-manager
- sanoid
- zfs (zfsStable ,zfsUnstable)
- zfstools

--------

Result of `nixpkgs-review pr 129026` at 6f1b155d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- libvirt_5_9_0
- libvmi
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable

  2 packages failed to build:

- linuxPackages_lqx.zfs <https://gist.github.com/361933d54747992c2058f2b9a3eec724> (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_zen.zfs <https://gist.github.com/1158f3255ad68e64014640ad867e4064> (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)

  36 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- collectd
- collectd-data
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- ...

  12 packages built successfully:

- haskellPackages.libzfs
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable ,linuxPackages_5_10.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable ,linuxPackages_4_14.zfsUnstable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable ,linuxPackages_4_19.zfsUnstable)
- linuxPackages_5_12.zfs (linuxPackages_5_12.zfsStable ,linuxPackages_5_12.zfsUnstable)
- linuxPackages_5_13.zfs (linuxPackages_5_13.zfsStable ,linuxPackages_5_13.zfsUnstable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest.zfsUnstable)
- linuxPackages_5_4.zfs (linuxPackages_5_4.zfsStable ,linuxPackages_5_4.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable ,linuxPackages_latest_hardened.zfsUnstable)
- sanoid
- zfs (zfsStable ,zfsUnstable)
- zfstools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
