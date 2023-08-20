From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.8.6 -> 2.8.9
Date: Sun, 20 Aug 2023 07:48:25 +0000
Message-ID: <250223.c1685213667@nixpkgs.nixlore.dev>
In-Reply-To: <250223@nixpkgs.nixlore.dev>
References: <250223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250223#issuecomment-1685213667
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250223` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.ena
- linuxKernel.packages.linux_lqx.ena
- linuxKernel.packages.linux_xanmod.ena
- linuxKernel.packages.linux_xanmod_latest.ena
- linuxKernel.packages.linux_xanmod_stable.ena
- linuxKernel.packages.linux_zen.ena
- linuxPackages_hardkernel_latest.ena
- linuxPackages_lqx.ena
- linuxPackages_xanmod.ena
- linuxPackages_xanmod_latest.ena
- linuxPackages_xanmod_stable.ena
- linuxPackages_zen.ena

  2 packages failed to build:

- linuxKernel.packages.linux_4_19.ena
- linuxPackages_4_19_hardened.ena (linuxKernel.packages.linux_4_19_hardened.ena)

  15 packages built:

- linuxKernel.packages.linux_4_14.ena
- linuxPackages_4_14_hardened.ena (linuxKernel.packages.linux_4_14_hardened.ena)
- linuxKernel.packages.linux_5_10.ena
- linuxPackages_5_10_hardened.ena (linuxKernel.packages.linux_5_10_hardened.ena)
- linuxKernel.packages.linux_5_15.ena
- linuxPackages_5_15_hardened.ena (linuxKernel.packages.linux_5_15_hardened.ena)
- linuxKernel.packages.linux_5_4.ena
- linuxPackages_5_4_hardened.ena (linuxKernel.packages.linux_5_4_hardened.ena)
- linuxPackages.ena (linuxKernel.packages.linux_6_1.ena)
- linuxPackages_hardened.ena (linuxPackages_6_1_hardened.ena)
- linuxPackages_latest.ena (linuxKernel.packages.linux_6_4.ena)
- linuxPackages_6_4_hardened.ena (linuxKernel.packages.linux_6_4_hardened.ena)
- linuxPackages_latest-libre.ena (linuxKernel.packages.linux_latest_libre.ena)
- linuxPackages-libre.ena (linuxKernel.packages.linux_libre.ena)
- linuxPackages_testing_bcachefs.ena (linuxKernel.packages.linux_testing_bcachefs.ena)
