From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jool: 4.1.9 -> 4.1.10
Date: Thu, 22 Jun 2023 02:15:48 +0000
Message-ID: <238956.r1492238066@nixpkgs.nixlore.dev>
In-Reply-To: <238956@nixpkgs.nixlore.dev>
References: <238956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238956#pullrequestreview-1492238066
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 238956` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.jool
- linuxPackages_hardkernel_latest.jool

  22 packages built:

- jool-cli
- jool-cli.man
- linuxKernel.packages.linux_4_14.jool
- linuxPackages_4_14_hardened.jool (linuxKernel.packages.linux_4_14_hardened.jool)
- linuxKernel.packages.linux_4_19.jool
- linuxPackages_4_19_hardened.jool (linuxKernel.packages.linux_4_19_hardened.jool)
- linuxKernel.packages.linux_5_10.jool
- linuxPackages_5_10_hardened.jool (linuxKernel.packages.linux_5_10_hardened.jool)
- linuxKernel.packages.linux_5_15.jool
- linuxPackages_5_15_hardened.jool (linuxKernel.packages.linux_5_15_hardened.jool)
- linuxKernel.packages.linux_5_4.jool
- linuxPackages_5_4_hardened.jool (linuxKernel.packages.linux_5_4_hardened.jool)
- linuxPackages.jool (linuxKernel.packages.linux_6_1.jool)
- linuxPackages_hardened.jool (linuxPackages_6_1_hardened.jool)
- linuxPackages_latest.jool (linuxKernel.packages.linux_6_3.jool)
- linuxPackages_latest-libre.jool (linuxKernel.packages.linux_latest_libre.jool)
- linuxPackages-libre.jool (linuxKernel.packages.linux_libre.jool)
- linuxPackages_lqx.jool (linuxKernel.packages.linux_lqx.jool)
- linuxPackages_testing_bcachefs.jool (linuxKernel.packages.linux_testing_bcachefs.jool)
- linuxPackages_xanmod.jool (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_xanmod_latest.jool (linuxKernel.packages.linux_xanmod_latest.jool ,linuxPackages_xanmod_stable.jool)
- linuxPackages_zen.jool (linuxKernel.packages.linux_zen.jool)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
