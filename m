From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf-linux: clean up code
Date: Sat, 19 Nov 2022 09:57:28 +0000
Message-ID: <201311.c1320848670@nixpkgs.nixlore.dev>
In-Reply-To: <201311@nixpkgs.nixlore.dev>
References: <201311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201311#issuecomment-1320848670
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 201311` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.perf
- linuxKernel.packages.linux_4_14.perf
- linuxKernel.packages.linux_4_14_hardened.perf
- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxPackages_4_14_hardened.perf
- linuxPackages_4_19_hardened.perf
- linuxPackages_hardkernel_latest.perf

  17 packages built:

- cargo-flamegraph
- linuxKernel.packages.linux_5_10.perf
- linuxPackages_5_10_hardened.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxPackages.perf (linuxKernel.packages.linux_5_15.perf)
- linuxPackages_hardened.perf (linuxPackages_5_15_hardened.perf)
- linuxKernel.packages.linux_5_4.perf
- linuxPackages_5_4_hardened.perf (linuxKernel.packages.linux_5_4_hardened.perf)
- linuxPackages_latest.perf (linuxKernel.packages.linux_6_0.perf)
- linuxKernel.packages.linux_6_0_hardened.perf
- linuxPackages_latest-libre.perf (linuxKernel.packages.linux_latest_libre.perf)
- linuxPackages-libre.perf (linuxKernel.packages.linux_libre.perf)
- linuxPackages_lqx.perf (linuxKernel.packages.linux_lqx.perf)
- linuxPackages_testing_bcachefs.perf (linuxKernel.packages.linux_testing_bcachefs.perf)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_latest.perf ,linuxPackages_xanmod_stable.perf)
- linuxPackages_zen.perf (linuxKernel.packages.linux_zen.perf)
- qtcreator
