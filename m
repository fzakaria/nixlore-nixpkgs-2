From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.11.0 -> 1.12.0
Date: Tue, 16 Aug 2022 13:19:14 +0000
Message-ID: <186648.c1216628450@nixpkgs.nixlore.dev>
In-Reply-To: <186648@nixpkgs.nixlore.dev>
References: <186648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186648#issuecomment-1216628450
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186648` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.evdi
- linuxKernel.packages.linux_4_14.evdi
- linuxKernel.packages.linux_4_14_hardened.evdi
- linuxKernel.packages.linux_4_9.evdi
- linuxKernel.packages.linux_testing_bcachefs.evdi
- linuxPackages_4_14_hardened.evdi
- linuxPackages_hardkernel_latest.evdi
- linuxPackages_testing_bcachefs.evdi

  3 packages failed to build:

- displaylink
- linuxPackages_5_4_hardened.evdi (linuxKernel.packages.linux_5_4_hardened.evdi)
- linuxPackages_latest-libre.evdi (linuxKernel.packages.linux_latest_libre.evdi)

  16 packages built:

- linuxKernel.packages.linux_4_19.evdi
- linuxPackages_4_19_hardened.evdi (linuxKernel.packages.linux_4_19_hardened.evdi)
- linuxKernel.packages.linux_5_10.evdi
- linuxPackages_5_10_hardened.evdi (linuxKernel.packages.linux_5_10_hardened.evdi)
- linuxPackages.evdi (linuxKernel.packages.linux_5_15.evdi)
- linuxPackages_hardened.evdi (linuxPackages_5_15_hardened.evdi)
- linuxKernel.packages.linux_5_18.evdi
- linuxPackages_5_18_hardened.evdi (linuxKernel.packages.linux_5_18_hardened.evdi)
- linuxPackages_latest.evdi (linuxKernel.packages.linux_5_19.evdi)
- linuxKernel.packages.linux_5_4.evdi
- linuxPackages-libre.evdi (linuxKernel.packages.linux_libre.evdi)
- linuxPackages_lqx.evdi (linuxKernel.packages.linux_lqx.evdi)
- linuxPackages_xanmod.evdi (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod_latest.evdi (linuxKernel.packages.linux_xanmod_latest.evdi)
- linuxPackages_xanmod_tt.evdi (linuxKernel.packages.linux_xanmod_tt.evdi)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)
