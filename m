From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8189es: 2022-10-30 -> 2023-03-14
Date: Mon, 01 May 2023 08:08:00 +0000
Message-ID: <229071.r1407436421@nixpkgs.nixlore.dev>
In-Reply-To: <229071@nixpkgs.nixlore.dev>
References: <229071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229071#pullrequestreview-1407436421
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes: https://github.com/jwrdegoede/rtl8189ES_linux/compare/e58bd86c9d9408c648b1246a0dd76b16856ec172...ae7b31e55526ca0e01d2a3310118530bff4f1055

Result of `nixpkgs-review pr 229071` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8189es
- linuxPackages_hardkernel_latest.rtl8189es

  1 package failed to build:

- linuxPackages_5_4_hardened.rtl8189es (linuxKernel.packages.linux_5_4_hardened.rtl8189es)

  20 packages built:

- linuxKernel.packages.linux_4_14.rtl8189es
- linuxPackages_4_14_hardened.rtl8189es (linuxKernel.packages.linux_4_14_hardened.rtl8189es)
- linuxKernel.packages.linux_4_19.rtl8189es
- linuxPackages_4_19_hardened.rtl8189es (linuxKernel.packages.linux_4_19_hardened.rtl8189es)
- linuxKernel.packages.linux_5_10.rtl8189es
- linuxPackages_5_10_hardened.rtl8189es (linuxKernel.packages.linux_5_10_hardened.rtl8189es)
- linuxKernel.packages.linux_5_15.rtl8189es
- linuxPackages_5_15_hardened.rtl8189es (linuxKernel.packages.linux_5_15_hardened.rtl8189es)
- linuxKernel.packages.linux_5_4.rtl8189es
- linuxPackages.rtl8189es (linuxKernel.packages.linux_6_1.rtl8189es)
- linuxPackages_hardened.rtl8189es (linuxPackages_6_1_hardened.rtl8189es)
- linuxKernel.packages.linux_6_2.rtl8189es
- linuxPackages_latest.rtl8189es (linuxKernel.packages.linux_6_3.rtl8189es)
- linuxPackages_latest-libre.rtl8189es (linuxKernel.packages.linux_latest_libre.rtl8189es)
- linuxPackages-libre.rtl8189es (linuxKernel.packages.linux_libre.rtl8189es)
- linuxPackages_lqx.rtl8189es (linuxKernel.packages.linux_lqx.rtl8189es)
- linuxPackages_testing_bcachefs.rtl8189es (linuxKernel.packages.linux_testing_bcachefs.rtl8189es)
- linuxPackages_xanmod.rtl8189es (linuxKernel.packages.linux_xanmod.rtl8189es)
- linuxPackages_xanmod_latest.rtl8189es (linuxKernel.packages.linux_xanmod_latest.rtl8189es ,linuxPackages_xanmod_stable.rtl8189es)
- linuxPackages_zen.rtl8189es (linuxKernel.packages.linux_zen.rtl8189es)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
