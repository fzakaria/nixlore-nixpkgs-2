From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8821cu: 2022-05-07 -> 2022-12-07
Date: Wed, 14 Dec 2022 21:20:07 +0000
Message-ID: <206083.c1352219521@nixpkgs.nixlore.dev>
In-Reply-To: <206083@nixpkgs.nixlore.dev>
References: <206083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206083#issuecomment-1352219521
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 206083` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8821cu
- linuxPackages_hardkernel_latest.rtl8821cu

  19 packages built:

- linuxKernel.packages.linux_4_14.rtl8821cu
- linuxPackages_4_14_hardened.rtl8821cu (linuxKernel.packages.linux_4_14_hardened.rtl8821cu)
- linuxKernel.packages.linux_4_19.rtl8821cu
- linuxPackages_4_19_hardened.rtl8821cu (linuxKernel.packages.linux_4_19_hardened.rtl8821cu)
- linuxKernel.packages.linux_5_10.rtl8821cu
- linuxPackages_5_10_hardened.rtl8821cu (linuxKernel.packages.linux_5_10_hardened.rtl8821cu)
- linuxPackages.rtl8821cu (linuxKernel.packages.linux_5_15.rtl8821cu)
- linuxPackages_hardened.rtl8821cu (linuxPackages_5_15_hardened.rtl8821cu)
- linuxKernel.packages.linux_5_4.rtl8821cu
- linuxKernel.packages.linux_6_0.rtl8821cu
- linuxKernel.packages.linux_6_0_hardened.rtl8821cu
- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_6_1.rtl8821cu)
- linuxPackages_latest-libre.rtl8821cu (linuxKernel.packages.linux_latest_libre.rtl8821cu)
- linuxPackages-libre.rtl8821cu (linuxKernel.packages.linux_libre.rtl8821cu)
- linuxPackages_lqx.rtl8821cu (linuxKernel.packages.linux_lqx.rtl8821cu)
- linuxPackages_testing_bcachefs.rtl8821cu (linuxKernel.packages.linux_testing_bcachefs.rtl8821cu)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod_latest.rtl8821cu (linuxKernel.packages.linux_xanmod_latest.rtl8821cu ,linuxPackages_xanmod_stable.rtl8821cu)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)
