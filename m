From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (k)vdo: 8.1.1.360 -> 8.2.0.2
Date: Thu, 21 Jul 2022 19:46:05 +0000
Message-ID: <182204.c1191868351@nixpkgs.nixlore.dev>
In-Reply-To: <182204@nixpkgs.nixlore.dev>
References: <182204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182204#issuecomment-1191868351
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 182204` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.kvdo
- linuxKernel.packages.linux_4_14.kvdo
- linuxKernel.packages.linux_4_14_hardened.kvdo
- linuxKernel.packages.linux_4_19.kvdo
- linuxKernel.packages.linux_4_19_hardened.kvdo
- linuxKernel.packages.linux_4_9.kvdo
- linuxKernel.packages.linux_5_10.kvdo
- linuxKernel.packages.linux_5_10_hardened.kvdo
- linuxKernel.packages.linux_5_18.kvdo
- linuxKernel.packages.linux_5_18_hardened.kvdo
- linuxKernel.packages.linux_5_4.kvdo
- linuxKernel.packages.linux_5_4_hardened.kvdo
- linuxKernel.packages.linux_latest_libre.kvdo
- linuxKernel.packages.linux_lqx.kvdo
- linuxKernel.packages.linux_testing_bcachefs.kvdo
- linuxKernel.packages.linux_xanmod_latest.kvdo
- linuxKernel.packages.linux_zen.kvdo
- linuxPackages_4_14_hardened.kvdo
- linuxPackages_4_19_hardened.kvdo
- linuxPackages_5_10_hardened.kvdo
- linuxPackages_5_18_hardened.kvdo
- linuxPackages_5_4_hardened.kvdo
- linuxPackages_hardkernel_latest.kvdo
- linuxPackages_latest-libre.kvdo
- linuxPackages_latest.kvdo
- linuxPackages_lqx.kvdo
- linuxPackages_testing_bcachefs.kvdo
- linuxPackages_xanmod_latest.kvdo
- linuxPackages_zen.kvdo

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  6 packages built:

- linuxPackages.kvdo (linuxKernel.packages.linux_5_15.kvdo)
- linuxPackages_hardened.kvdo (linuxPackages_5_15_hardened.kvdo)
- linuxPackages-libre.kvdo (linuxKernel.packages.linux_libre.kvdo)
- linuxPackages_xanmod.kvdo (linuxKernel.packages.linux_xanmod.kvdo)
- lvm2_vdo
- vdo
