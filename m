From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dpdk: 20.05 -> 21.02
Date: Wed, 19 May 2021 16:50:48 +0000
Message-ID: <122588.r663446752@nixpkgs.nixlore.dev>
In-Reply-To: <122588@nixpkgs.nixlore.dev>
References: <122588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122588#pullrequestreview-663446752
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise LGTM

```
https://github.com/NixOS/nixpkgs/pull/122588

5 packages marked as broken and skipped:
linuxPackages-libre.dpdk linuxPackages_hardkernel_4_14.dpdk linuxPackages_hardkernel_latest.dpdk linuxPackages_latest-libre.dpdk ofp

3 packages failed to build:
odp-dpdk pktgen spdk

14 packages built:
dpdk linuxPackages.dpdk linuxPackages_4_14.dpdk linuxPackages_4_19.dpdk linuxPackages_4_4.dpdk linuxPackages_4_9.dpdk linuxPackages_5_11.dpdk linuxPackages_5_4.dpdk linuxPackages_hardened.dpdk linuxPackages_latest_hardened.dpdk linuxPackages_lqx.dpdk linuxPackages_testing_bcachefs.dpdk linuxPackages_xanmod.dpdk linuxPackages_zen.dpdk
```
