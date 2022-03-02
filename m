From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xone: init package and module
Date: Wed, 02 Mar 2022 16:26:30 +0000
Message-ID: <161008.c1057118314@nixpkgs.nixlore.dev>
In-Reply-To: <161008@nixpkgs.nixlore.dev>
References: <161008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161008#issuecomment-1057118314
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 161008` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  14 packages built:

- linuxPackages.xone (linuxKernel.packages.linux_5_10.xone)
- linuxPackages_hardened.xone (linuxPackages_5_10_hardened.xone)
- linuxKernel.packages.linux_5_15.xone
- linuxPackages_5_15_hardened.xone (linuxKernel.packages.linux_5_15_hardened.xone)
- linuxPackages_latest.xone (linuxKernel.packages.linux_5_16.xone)
- linuxKernel.packages.linux_5_4.xone
- linuxPackages_5_4_hardened.xone (linuxKernel.packages.linux_5_4_hardened.xone)
- linuxPackages_latest-libre.xone (linuxKernel.packages.linux_latest_libre.xone)
- linuxPackages-libre.xone (linuxKernel.packages.linux_libre.xone)
- linuxPackages_lqx.xone (linuxKernel.packages.linux_lqx.xone)
- linuxPackages_testing_bcachefs.xone (linuxKernel.packages.linux_testing_bcachefs.xone)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- xow_dongle-firmware
