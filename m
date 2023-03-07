From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] linuxPackages.tuxedo-keyboard: 3.1.1 -> 3.1.4
Date: Tue, 07 Mar 2023 21:00:24 +0000
Message-ID: <220031.c1458867848@nixpkgs.nixlore.dev>
In-Reply-To: <220031@nixpkgs.nixlore.dev>
References: <220031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220031#issuecomment-1458867848
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220031` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.tuxedo-keyboard
- linuxPackages_hardkernel_latest.tuxedo-keyboard

  18 packages built:

- linuxKernel.packages.linux_4_14.tuxedo-keyboard
- linuxPackages_4_14_hardened.tuxedo-keyboard (linuxKernel.packages.linux_4_14_hardened.tuxedo-keyboard)
- linuxKernel.packages.linux_4_19.tuxedo-keyboard
- linuxPackages_4_19_hardened.tuxedo-keyboard (linuxKernel.packages.linux_4_19_hardened.tuxedo-keyboard)
- linuxKernel.packages.linux_5_10.tuxedo-keyboard
- linuxPackages_5_10_hardened.tuxedo-keyboard (linuxKernel.packages.linux_5_10_hardened.tuxedo-keyboard)
- linuxPackages.tuxedo-keyboard (linuxKernel.packages.linux_5_15.tuxedo-keyboard)
- linuxPackages_hardened.tuxedo-keyboard (linuxPackages_5_15_hardened.tuxedo-keyboard)
- linuxKernel.packages.linux_5_4.tuxedo-keyboard
- linuxKernel.packages.linux_6_1.tuxedo-keyboard
- linuxPackages_6_1_hardened.tuxedo-keyboard (linuxKernel.packages.linux_6_1_hardened.tuxedo-keyboard)
- linuxPackages_latest.tuxedo-keyboard (linuxKernel.packages.linux_6_2.tuxedo-keyboard)
- linuxPackages_latest-libre.tuxedo-keyboard (linuxKernel.packages.linux_latest_libre.tuxedo-keyboard)
- linuxPackages-libre.tuxedo-keyboard (linuxKernel.packages.linux_libre.tuxedo-keyboard)
- linuxPackages_lqx.tuxedo-keyboard (linuxKernel.packages.linux_lqx.tuxedo-keyboard)
- linuxPackages_xanmod.tuxedo-keyboard (linuxKernel.packages.linux_xanmod.tuxedo-keyboard)
- linuxPackages_xanmod_latest.tuxedo-keyboard (linuxKernel.packages.linux_xanmod_latest.tuxedo-keyboard ,linuxPackages_xanmod_stable.tuxedo-keyboard)
- linuxPackages_zen.tuxedo-keyboard (linuxKernel.packages.linux_zen.tuxedo-keyboard)
