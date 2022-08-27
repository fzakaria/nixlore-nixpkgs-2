From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8812au: 5.9.3.2.20210427 -> 5.15.6.20210629
Date: Sat, 27 Aug 2022 13:49:10 +0000
Message-ID: <182177.c1229195933@nixpkgs.nixlore.dev>
In-Reply-To: <182177@nixpkgs.nixlore.dev>
References: <182177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182177#issuecomment-1229195933
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 182177` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8812au
- linuxKernel.packages.linux_testing_bcachefs.rtl8812au
- linuxPackages_hardkernel_latest.rtl8812au
- linuxPackages_testing_bcachefs.rtl8812au

  20 packages built:

- linuxKernel.packages.linux_4_14.rtl8812au
- linuxPackages_4_14_hardened.rtl8812au (linuxKernel.packages.linux_4_14_hardened.rtl8812au)
- linuxKernel.packages.linux_4_19.rtl8812au
- linuxPackages_4_19_hardened.rtl8812au (linuxKernel.packages.linux_4_19_hardened.rtl8812au)
- linuxKernel.packages.linux_4_9.rtl8812au
- linuxKernel.packages.linux_5_10.rtl8812au
- linuxPackages_5_10_hardened.rtl8812au (linuxKernel.packages.linux_5_10_hardened.rtl8812au)
- linuxPackages.rtl8812au (linuxKernel.packages.linux_5_15.rtl8812au)
- linuxPackages_hardened.rtl8812au (linuxPackages_5_15_hardened.rtl8812au)
- linuxKernel.packages.linux_5_18.rtl8812au
- linuxPackages_5_18_hardened.rtl8812au (linuxKernel.packages.linux_5_18_hardened.rtl8812au)
- linuxPackages_latest.rtl8812au (linuxKernel.packages.linux_5_19.rtl8812au)
- linuxKernel.packages.linux_5_4.rtl8812au
- linuxPackages_latest-libre.rtl8812au (linuxKernel.packages.linux_latest_libre.rtl8812au)
- linuxPackages-libre.rtl8812au (linuxKernel.packages.linux_libre.rtl8812au)
- linuxPackages_lqx.rtl8812au (linuxKernel.packages.linux_lqx.rtl8812au)
- linuxPackages_xanmod.rtl8812au (linuxKernel.packages.linux_xanmod.rtl8812au)
- linuxPackages_xanmod_latest.rtl8812au (linuxKernel.packages.linux_xanmod_latest.rtl8812au)
- linuxPackages_xanmod_tt.rtl8812au (linuxKernel.packages.linux_xanmod_tt.rtl8812au)
- linuxPackages_zen.rtl8812au (linuxKernel.packages.linux_zen.rtl8812au)
