From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ithc: init at unstable-2022-06-07
Date: Mon, 25 Jul 2022 11:41:56 +0000
Message-ID: <181330.c1193941525@nixpkgs.nixlore.dev>
In-Reply-To: <181330@nixpkgs.nixlore.dev>
References: <181330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181330#issuecomment-1193941525
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 181330` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.ithc
- linuxKernel.packages.linux_testing_bcachefs.ithc
- linuxPackages_hardkernel_latest.ithc
- linuxPackages_testing_bcachefs.ithc

  7 packages failed to build:

- linuxKernel.packages.linux_4_14.ithc
- linuxPackages_4_14_hardened.ithc (linuxKernel.packages.linux_4_14_hardened.ithc)
- linuxKernel.packages.linux_4_19.ithc
- linuxPackages_4_19_hardened.ithc (linuxKernel.packages.linux_4_19_hardened.ithc)
- linuxKernel.packages.linux_4_9.ithc
- linuxKernel.packages.linux_5_4.ithc
- linuxPackages_5_4_hardened.ithc (linuxKernel.packages.linux_5_4_hardened.ithc)

  13 packages built:

- linuxKernel.packages.linux_5_10.ithc
- linuxPackages_5_10_hardened.ithc (linuxKernel.packages.linux_5_10_hardened.ithc)
- linuxPackages.ithc (linuxKernel.packages.linux_5_15.ithc)
- linuxPackages_hardened.ithc (linuxPackages_5_15_hardened.ithc)
- linuxPackages_latest.ithc (linuxKernel.packages.linux_5_18.ithc)
- linuxPackages_5_18_hardened.ithc (linuxKernel.packages.linux_5_18_hardened.ithc)
- linuxPackages_latest-libre.ithc (linuxKernel.packages.linux_latest_libre.ithc)
- linuxPackages-libre.ithc (linuxKernel.packages.linux_libre.ithc)
- linuxPackages_lqx.ithc (linuxKernel.packages.linux_lqx.ithc)
- linuxPackages_xanmod.ithc (linuxKernel.packages.linux_xanmod.ithc)
- linuxPackages_xanmod_latest.ithc (linuxKernel.packages.linux_xanmod_latest.ithc)
- linuxPackages_xanmod_tt.ithc (linuxKernel.packages.linux_xanmod_tt.ithc)
- linuxPackages_zen.ithc (linuxKernel.packages.linux_zen.ithc)
