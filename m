From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_testing.perf: fix patchShebang
Date: Sun, 06 Aug 2023 19:49:45 +0000
Message-ID: <247566.c1666953733@nixpkgs.nixlore.dev>
In-Reply-To: <247566@nixpkgs.nixlore.dev>
References: <247566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247566#issuecomment-1666953733
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 247566` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.perf
- linuxKernel.packages.hardkernel_4_14.perf.debug
- linuxKernel.packages.linux_4_14.perf
- linuxKernel.packages.linux_4_14.perf.debug
- linuxKernel.packages.linux_4_14_hardened.perf
- linuxKernel.packages.linux_4_14_hardened.perf.debug
- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19.perf.debug
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_19_hardened.perf.debug

  32 packages built:

- cargo-flamegraph
- linuxKernel.packages.linux_5_10.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxKernel.packages.linux_5_10.perf.debug (linuxKernel.packages.linux_5_10_hardened.perf.debug)
- linuxKernel.packages.linux_5_15.perf
- linuxKernel.packages.linux_5_15.perf.debug
- linuxKernel.packages.linux_5_15_hardened.perf
- linuxKernel.packages.linux_5_15_hardened.perf.debug
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.perf.debug
- linuxKernel.packages.linux_5_4_hardened.perf
- linuxKernel.packages.linux_5_4_hardened.perf.debug
- linuxKernel.packages.linux_6_1.perf
- linuxKernel.packages.linux_6_1.perf.debug
- linuxKernel.packages.linux_hardened.perf (linuxKernel.packages.linux_6_1_hardened.perf)
- linuxKernel.packages.linux_hardened.perf.debug (linuxKernel.packages.linux_6_1_hardened.perf.debug)
- linuxKernel.packages.linux_6_4.perf (linuxKernel.packages.linux_testing_bcachefs.perf)
- linuxKernel.packages.linux_6_4.perf.debug (linuxKernel.packages.linux_testing_bcachefs.perf.debug)
- linuxKernel.packages.linux_6_4_hardened.perf
- linuxKernel.packages.linux_6_4_hardened.perf.debug
- linuxKernel.packages.linux_latest_libre.perf
- linuxKernel.packages.linux_latest_libre.perf.debug
- linuxKernel.packages.linux_libre.perf
- linuxKernel.packages.linux_libre.perf.debug
- linuxKernel.packages.linux_lqx.perf
- linuxKernel.packages.linux_lqx.perf.debug
- linuxKernel.packages.linux_xanmod.perf
- linuxKernel.packages.linux_xanmod.perf.debug
- linuxKernel.packages.linux_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_stable.perf)
- linuxKernel.packages.linux_xanmod_latest.perf.debug (linuxKernel.packages.linux_xanmod_stable.perf.debug)
- linuxKernel.packages.linux_zen.perf
- linuxKernel.packages.linux_zen.perf.debug
- qtcreator
