From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 13:41:16 +0000
Message-ID: <243569.c1636772949@nixpkgs.nixlore.dev>
In-Reply-To: <243569@nixpkgs.nixlore.dev>
References: <243569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243569#issuecomment-1636772949
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243569` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.trelay
- linuxPackages_hardkernel_latest.trelay

  23 packages built:

- linuxKernel.packages.linux_4_14.trelay
- linuxPackages_4_14_hardened.trelay (linuxKernel.packages.linux_4_14_hardened.trelay)
- linuxKernel.packages.linux_4_19.trelay
- linuxPackages_4_19_hardened.trelay (linuxKernel.packages.linux_4_19_hardened.trelay)
- linuxKernel.packages.linux_5_10.trelay
- linuxPackages_5_10_hardened.trelay (linuxKernel.packages.linux_5_10_hardened.trelay)
- linuxKernel.packages.linux_5_15.trelay
- linuxPackages_5_15_hardened.trelay (linuxKernel.packages.linux_5_15_hardened.trelay)
- linuxKernel.packages.linux_5_4.trelay
- linuxPackages_5_4_hardened.trelay (linuxKernel.packages.linux_5_4_hardened.trelay)
- linuxPackages.trelay (linuxKernel.packages.linux_6_1.trelay)
- linuxPackages_hardened.trelay (linuxPackages_6_1_hardened.trelay)
- linuxKernel.packages.linux_6_3.trelay
- linuxPackages_6_3_hardened.trelay (linuxKernel.packages.linux_6_3_hardened.trelay)
- linuxPackages_latest.trelay (linuxKernel.packages.linux_6_4.trelay)
- linuxPackages_6_4_hardened.trelay (linuxKernel.packages.linux_6_4_hardened.trelay)
- linuxPackages_latest-libre.trelay (linuxKernel.packages.linux_latest_libre.trelay)
- linuxPackages-libre.trelay (linuxKernel.packages.linux_libre.trelay)
- linuxPackages_lqx.trelay (linuxKernel.packages.linux_lqx.trelay)
- linuxPackages_testing_bcachefs.trelay (linuxKernel.packages.linux_testing_bcachefs.trelay)
- linuxPackages_xanmod.trelay (linuxKernel.packages.linux_xanmod.trelay)
- linuxPackages_xanmod_latest.trelay (linuxKernel.packages.linux_xanmod_latest.trelay ,linuxPackages_xanmod_stable.trelay)
- linuxPackages_zen.trelay (linuxKernel.packages.linux_zen.trelay)
