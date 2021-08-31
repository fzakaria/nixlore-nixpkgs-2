From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs: fix m4 script when not using GCC
Date: Tue, 31 Aug 2021 07:12:59 +0000
Message-ID: <136251.c908964402@nixpkgs.nixlore.dev>
In-Reply-To: <136251@nixpkgs.nixlore.dev>
References: <136251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136251#issuecomment-908964402
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136251` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- linuxPackages-libre.zfs
- linuxPackages-libre.zfsStable
- linuxPackages-libre.zfsUnstable
- linuxPackages_5_14.zfs
- linuxPackages_5_14.zfsStable
- linuxPackages_5_14.zfsUnstable
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_latest-libre.zfs
- linuxPackages_latest-libre.zfsStable
- linuxPackages_latest-libre.zfsUnstable
- linuxPackages_latest.zfs
- linuxPackages_latest.zfsStable
- linuxPackages_latest.zfsUnstable

  15 packages built:

- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable ,linuxPackages_5_10.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable ,linuxPackages_4_14.zfsUnstable)
- linuxPackages_4_14_hardened.zfs (linuxPackages_4_14_hardened.zfsStable ,linuxPackages_4_14_hardened.zfsUnstable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable ,linuxPackages_4_19.zfsUnstable)
- linuxPackages_4_19_hardened.zfs (linuxPackages_4_19_hardened.zfsStable ,linuxPackages_4_19_hardened.zfsUnstable)
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable ,linuxPackages_4_4.zfsUnstable)
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable ,linuxPackages_4_9.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_5_10_hardened.zfs ,linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxPackages_5_13.zfs (linuxPackages_5_13.zfsStable ,linuxPackages_5_13.zfsUnstable)
- linuxPackages_5_4.zfs (linuxPackages_5_4.zfsStable ,linuxPackages_5_4.zfsUnstable)
- linuxPackages_5_4_hardened.zfs (linuxPackages_5_4_hardened.zfsStable ,linuxPackages_5_4_hardened.zfsUnstable)
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable ,linuxPackages_testing_bcachefs.zfsUnstable)
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
