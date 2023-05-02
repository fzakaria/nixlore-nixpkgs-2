From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] linuxPackages.rtl8189es: 2022-10-30 -> 2023-03-14
Date: Tue, 02 May 2023 01:51:22 +0000
Message-ID: <229248.r1408290548@nixpkgs.nixlore.dev>
In-Reply-To: <229248@nixpkgs.nixlore.dev>
References: <229248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229248#pullrequestreview-1408290548
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 229248` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8189es
- linuxPackages_hardkernel_latest.rtl8189es

  18 packages built:

- linuxKernel.packages.linux_4_14.rtl8189es
- linuxPackages_4_14_hardened.rtl8189es (linuxKernel.packages.linux_4_14_hardened.rtl8189es)
- linuxKernel.packages.linux_4_19.rtl8189es
- linuxPackages_4_19_hardened.rtl8189es (linuxKernel.packages.linux_4_19_hardened.rtl8189es)
- linuxKernel.packages.linux_5_10.rtl8189es
- linuxPackages_5_10_hardened.rtl8189es (linuxKernel.packages.linux_5_10_hardened.rtl8189es)
- linuxPackages.rtl8189es (linuxKernel.packages.linux_5_15.rtl8189es)
- linuxPackages_hardened.rtl8189es (linuxPackages_5_15_hardened.rtl8189es)
- linuxKernel.packages.linux_5_4.rtl8189es
- linuxKernel.packages.linux_6_1.rtl8189es
- linuxPackages_6_1_hardened.rtl8189es (linuxKernel.packages.linux_6_1_hardened.rtl8189es)
- linuxPackages_latest.rtl8189es (linuxKernel.packages.linux_6_2.rtl8189es)
- linuxPackages_latest-libre.rtl8189es (linuxKernel.packages.linux_latest_libre.rtl8189es)
- linuxPackages-libre.rtl8189es (linuxKernel.packages.linux_libre.rtl8189es)
- linuxPackages_lqx.rtl8189es (linuxKernel.packages.linux_lqx.rtl8189es)
- linuxPackages_xanmod.rtl8189es (linuxKernel.packages.linux_xanmod.rtl8189es)
- linuxPackages_xanmod_latest.rtl8189es (linuxKernel.packages.linux_xanmod_latest.rtl8189es ,linuxPackages_xanmod_stable.rtl8189es)
- linuxPackages_zen.rtl8189es (linuxKernel.packages.linux_zen.rtl8189es)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
