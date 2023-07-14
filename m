From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport release-23.05] tuxedo-keyboard: 3.1.4 -> 3.2.7
Date: Fri, 14 Jul 2023 08:32:04 +0000
Message-ID: <243426.c1635501041@nixpkgs.nixlore.dev>
In-Reply-To: <243426@nixpkgs.nixlore.dev>
References: <243426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243426#issuecomment-1635501041
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243426` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxKernel.packages.linux_4_14.tuxedo-keyboard
- linuxKernel.packages.linux_4_14_hardened.tuxedo-keyboard
- linuxKernel.packages.linux_4_19.tuxedo-keyboard
- linuxKernel.packages.linux_4_19_hardened.tuxedo-keyboard
- linuxKernel.packages.linux_5_4.tuxedo-keyboard
- linuxKernel.packages.linux_5_4_hardened.tuxedo-keyboard

  16 packages built:

- linuxKernel.packages.linux_5_10.tuxedo-keyboard
- linuxKernel.packages.linux_5_10_hardened.tuxedo-keyboard
- linuxKernel.packages.linux_5_15.tuxedo-keyboard
- linuxKernel.packages.linux_5_15_hardened.tuxedo-keyboard
- linuxKernel.packages.linux_6_1.tuxedo-keyboard
- linuxKernel.packages.linux_hardened.tuxedo-keyboard (linuxKernel.packages.linux_6_1_hardened.tuxedo-keyboard)
- linuxKernel.packages.linux_6_3.tuxedo-keyboard
- linuxKernel.packages.linux_6_3_hardened.tuxedo-keyboard
- linuxKernel.packages.linux_6_4.tuxedo-keyboard
- linuxKernel.packages.linux_latest_libre.tuxedo-keyboard
- linuxKernel.packages.linux_libre.tuxedo-keyboard
- linuxKernel.packages.linux_lqx.tuxedo-keyboard
- linuxKernel.packages.linux_testing_bcachefs.tuxedo-keyboard
- linuxKernel.packages.linux_xanmod.tuxedo-keyboard
- linuxKernel.packages.linux_xanmod_latest.tuxedo-keyboard (linuxKernel.packages.linux_xanmod_stable.tuxedo-keyboard)
- linuxKernel.packages.linux_zen.tuxedo-keyboard
