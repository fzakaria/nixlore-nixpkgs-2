From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] sysdig: 0.31.5 -> 0.32.0
Date: Fri, 14 Jul 2023 07:02:30 +0000
Message-ID: <243395.c1635380591@nixpkgs.nixlore.dev>
In-Reply-To: <243395@nixpkgs.nixlore.dev>
References: <243395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243395#issuecomment-1635380591
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243395` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- linuxKernel.packages.linux_4_14_hardened.sysdig
- linuxKernel.packages.linux_4_19_hardened.sysdig
- linuxKernel.packages.linux_5_4_hardened.sysdig

  20 packages built:

- linuxKernel.packages.linux_4_14.sysdig
- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxKernel.packages.linux_5_10_hardened.sysdig
- linuxKernel.packages.linux_5_15.sysdig
- linuxKernel.packages.linux_5_15_hardened.sysdig
- linuxKernel.packages.linux_5_4.sysdig
- linuxKernel.packages.linux_6_1.sysdig
- linuxKernel.packages.linux_hardened.sysdig (linuxKernel.packages.linux_6_1_hardened.sysdig)
- linuxKernel.packages.linux_6_3.sysdig
- linuxKernel.packages.linux_6_3_hardened.sysdig
- linuxKernel.packages.linux_6_4.sysdig
- linuxKernel.packages.linux_latest_libre.sysdig
- linuxKernel.packages.linux_libre.sysdig
- linuxKernel.packages.linux_lqx.sysdig
- linuxKernel.packages.linux_testing_bcachefs.sysdig
- linuxKernel.packages.linux_xanmod.sysdig
- linuxKernel.packages.linux_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_stable.sysdig)
- linuxKernel.packages.linux_zen.sysdig
- sysdig
