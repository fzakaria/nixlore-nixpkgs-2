From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: unstable-2021-11-19 -> unstable-2022-06-01
Date: Tue, 28 Jun 2022 07:12:21 +0000
Message-ID: <179380.c1168323989@nixpkgs.nixlore.dev>
In-Reply-To: <179380@nixpkgs.nixlore.dev>
References: <179380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179380#issuecomment-1168323989
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179380` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8821ce
- linuxKernel.packages.linux_testing_bcachefs.rtl8821ce
- linuxPackages_hardkernel_latest.rtl8821ce
- linuxPackages_testing_bcachefs.rtl8821ce

  19 packages built:

- linuxKernel.packages.linux_4_14.rtl8821ce
- linuxPackages_4_14_hardened.rtl8821ce (linuxKernel.packages.linux_4_14_hardened.rtl8821ce)
- linuxKernel.packages.linux_4_19.rtl8821ce
- linuxPackages_4_19_hardened.rtl8821ce (linuxKernel.packages.linux_4_19_hardened.rtl8821ce)
- linuxKernel.packages.linux_4_9.rtl8821ce
- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxPackages_5_10_hardened.rtl8821ce (linuxKernel.packages.linux_5_10_hardened.rtl8821ce)
- linuxPackages.rtl8821ce (linuxKernel.packages.linux_5_15.rtl8821ce)
- linuxPackages_hardened.rtl8821ce (linuxPackages_5_15_hardened.rtl8821ce)
- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_5_18.rtl8821ce)
- linuxPackages_5_18_hardened.rtl8821ce (linuxKernel.packages.linux_5_18_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxPackages_5_4_hardened.rtl8821ce (linuxKernel.packages.linux_5_4_hardened.rtl8821ce)
- linuxPackages_latest-libre.rtl8821ce (linuxKernel.packages.linux_latest_libre.rtl8821ce)
- linuxPackages-libre.rtl8821ce (linuxKernel.packages.linux_libre.rtl8821ce)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
