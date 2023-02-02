From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.rtl8814au: unstable-2022-08-18 -> unstable-2022-11-09
Date: Thu, 02 Feb 2023 21:33:07 +0000
Message-ID: <214261.c1414402424@nixpkgs.nixlore.dev>
In-Reply-To: <214261@nixpkgs.nixlore.dev>
References: <214261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214261#issuecomment-1414402424
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214261` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxKernel.packages.linux_testing_bcachefs.rtl8814au

  17 packages built:

- linuxKernel.packages.linux_4_14.rtl8814au
- linuxKernel.packages.linux_4_14_hardened.rtl8814au
- linuxKernel.packages.linux_4_19.rtl8814au
- linuxKernel.packages.linux_4_19_hardened.rtl8814au
- linuxKernel.packages.linux_5_10.rtl8814au
- linuxKernel.packages.linux_5_10_hardened.rtl8814au
- linuxKernel.packages.linux_5_15.rtl8814au
- linuxKernel.packages.linux_hardened.rtl8814au (linuxKernel.packages.linux_5_15_hardened.rtl8814au)
- linuxKernel.packages.linux_5_4.rtl8814au
- linuxKernel.packages.linux_6_1.rtl8814au
- linuxKernel.packages.linux_6_1_hardened.rtl8814au
- linuxKernel.packages.linux_latest_libre.rtl8814au
- linuxKernel.packages.linux_libre.rtl8814au
- linuxKernel.packages.linux_lqx.rtl8814au
- linuxKernel.packages.linux_xanmod.rtl8814au
- linuxKernel.packages.linux_xanmod_latest.rtl8814au (linuxKernel.packages.linux_xanmod_stable.rtl8814au)
- linuxKernel.packages.linux_zen.rtl8814au
