From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_1.8.6_=E2=86=92_1.8.7_(emergency_fix_f?= =?utf-8?q?or_unix_timestamp_0x60000000)?=
Date: Fri, 15 Jan 2021 09:12:27 +0000
Message-ID: <109428.c760770742@nixpkgs.nixlore.dev>
In-Reply-To: <109428@nixpkgs.nixlore.dev>
References: <109428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109428#issuecomment-760770742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 109428` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxPackages_hardened.openafs
- linuxPackages_hardened.openafs_1_8
- linuxPackages_hardkernel_4_14.openafs
- linuxPackages_hardkernel_4_14.openafs_1_8
- linuxPackages_hardkernel_latest.openafs
- linuxPackages_hardkernel_latest.openafs_1_8
- linuxPackages_latest_hardened.openafs
- linuxPackages_latest_hardened.openafs_1_8
- linuxPackages_latest_xen_dom0_hardened.openafs
- linuxPackages_latest_xen_dom0_hardened.openafs_1_8
- linuxPackages_xen_dom0_hardened.openafs
- linuxPackages_xen_dom0_hardened.openafs_1_8

  1 package failed to build:

- linuxPackages-libre.openafs (linuxPackages-libre.openafs_1_8)

  14 packages built:

- linuxPackages.openafs (linuxPackages.openafs_1_8 ,linuxPackages_5_4.openafs ,linuxPackages_5_4.openafs_1_8)
- linuxPackages_4_14.openafs (linuxPackages_4_14.openafs_1_8)
- linuxPackages_4_19.openafs (linuxPackages_4_19.openafs_1_8)
- linuxPackages_4_4.openafs (linuxPackages_4_4.openafs_1_8)
- linuxPackages_4_9.openafs (linuxPackages_4_9.openafs_1_8)
- linuxPackages_5_10.openafs (linuxPackages_5_10.openafs_1_8 ,linuxPackages_latest.openafs ,linuxPackages_latest.openafs_1_8)
- linuxPackages_5_9.openafs (linuxPackages_5_9.openafs_1_8)
- linuxPackages_latest-libre.openafs (linuxPackages_latest-libre.openafs_1_8)
- linuxPackages_latest_xen_dom0.openafs (linuxPackages_latest_xen_dom0.openafs_1_8)
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_testing_bcachefs.openafs (linuxPackages_testing_bcachefs.openafs_1_8)
- linuxPackages_xen_dom0.openafs (linuxPackages_xen_dom0.openafs_1_8)
- linuxPackages_zen.openafs (linuxPackages_zen.openafs_1_8)
- openafs (openafs_1_8)
