From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: fix build for newer kernels
Date: Thu, 16 Jun 2022 09:47:56 +0000
Message-ID: <177858.c1157459357@nixpkgs.nixlore.dev>
In-Reply-To: <177858@nixpkgs.nixlore.dev>
References: <177858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177858#issuecomment-1157459357
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 177858` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_14_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_4_19_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_10_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_15_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_17_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_18_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_4_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_hardened.rtl8188eus-aircrack

  13 packages failed to build:

- linuxKernel.packages.linux_4_14.rtl8188eus-aircrack
- linuxKernel.packages.linux_4_19.rtl8188eus-aircrack
- linuxKernel.packages.linux_4_9.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_10.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_15.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_17.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_18.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_4.rtl8188eus-aircrack
- linuxKernel.packages.linux_latest_libre.rtl8188eus-aircrack
- linuxKernel.packages.linux_libre.rtl8188eus-aircrack
- linuxKernel.packages.linux_lqx.rtl8188eus-aircrack
- linuxKernel.packages.linux_testing_bcachefs.rtl8188eus-aircrack
- linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack

  2 packages built:

- linuxKernel.packages.linux_xanmod_latest.rtl8188eus-aircrack
- linuxKernel.packages.linux_zen.rtl8188eus-aircrack
