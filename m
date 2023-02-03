From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.8.0 -> 2.8.2
Date: Fri, 03 Feb 2023 01:00:12 +0000
Message-ID: <210892.c1414569676@nixpkgs.nixlore.dev>
In-Reply-To: <210892@nixpkgs.nixlore.dev>
References: <210892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210892#issuecomment-1414569676
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 210892` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.ena
- linuxPackages_hardkernel_latest.ena

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build:

- linuxPackages_testing_bcachefs.ena (linuxKernel.packages.linux_testing_bcachefs.ena)

  17 packages built:

- linuxKernel.packages.linux_4_14.ena
- linuxPackages_4_14_hardened.ena (linuxKernel.packages.linux_4_14_hardened.ena)
- linuxKernel.packages.linux_4_19.ena
- linuxPackages_4_19_hardened.ena (linuxKernel.packages.linux_4_19_hardened.ena)
- linuxKernel.packages.linux_5_10.ena
- linuxPackages_5_10_hardened.ena (linuxKernel.packages.linux_5_10_hardened.ena)
- linuxPackages.ena (linuxKernel.packages.linux_5_15.ena)
- linuxPackages_hardened.ena (linuxPackages_5_15_hardened.ena)
- linuxKernel.packages.linux_5_4.ena
- linuxPackages_latest.ena (linuxKernel.packages.linux_6_1.ena)
- linuxPackages_6_1_hardened.ena (linuxKernel.packages.linux_6_1_hardened.ena)
- linuxPackages_latest-libre.ena (linuxKernel.packages.linux_latest_libre.ena)
- linuxPackages-libre.ena (linuxKernel.packages.linux_libre.ena)
- linuxPackages_lqx.ena (linuxKernel.packages.linux_lqx.ena)
- linuxPackages_xanmod.ena (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod_latest.ena (linuxKernel.packages.linux_xanmod_latest.ena ,linuxPackages_xanmod_stable.ena)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)
