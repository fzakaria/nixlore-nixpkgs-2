From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tuxedo-keyboard: 3.0.9 -> 3.1.1
Date: Fri, 09 Dec 2022 19:55:44 +0000
Message-ID: <205343.c1344726774@nixpkgs.nixlore.dev>
In-Reply-To: <205343@nixpkgs.nixlore.dev>
References: <205343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205343#issuecomment-1344726774
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 205343` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
- linuxPackages_latest.tuxedo-keyboard (linuxKernel.packages.linux_6_0.tuxedo-keyboard)
- linuxKernel.packages.linux_6_0_hardened.tuxedo-keyboard
- linuxPackages_latest-libre.tuxedo-keyboard (linuxKernel.packages.linux_latest_libre.tuxedo-keyboard)
- linuxPackages-libre.tuxedo-keyboard (linuxKernel.packages.linux_libre.tuxedo-keyboard)
- linuxPackages_lqx.tuxedo-keyboard (linuxKernel.packages.linux_lqx.tuxedo-keyboard)
- linuxPackages_testing_bcachefs.tuxedo-keyboard (linuxKernel.packages.linux_testing_bcachefs.tuxedo-keyboard)
- linuxPackages_xanmod.tuxedo-keyboard (linuxKernel.packages.linux_xanmod.tuxedo-keyboard)
- linuxPackages_xanmod_latest.tuxedo-keyboard (linuxKernel.packages.linux_xanmod_latest.tuxedo-keyboard ,linuxPackages_xanmod_stable.tuxedo-keyboard)
- linuxPackages_zen.tuxedo-keyboard (linuxKernel.packages.linux_zen.tuxedo-keyboard)
