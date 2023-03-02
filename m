From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.perf: add libtraceevent to build depends
Date: Thu, 02 Mar 2023 23:51:00 +0000
Message-ID: <219259.c1452739887@nixpkgs.nixlore.dev>
In-Reply-To: <219259@nixpkgs.nixlore.dev>
References: <219259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219259#issuecomment-1452739887
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219259` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.perf
- linuxKernel.packages.linux_4_14.perf
- linuxKernel.packages.linux_4_14_hardened.perf
- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19_hardened.perf

  15 packages built:

- cargo-flamegraph
- linuxKernel.packages.linux_5_10.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxKernel.packages.linux_5_15.perf (linuxKernel.packages.linux_5_15_hardened.perf ,linuxKernel.packages.linux_hardened.perf)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4_hardened.perf
- linuxKernel.packages.linux_6_1.perf (linuxKernel.packages.linux_6_1_hardened.perf)
- linuxKernel.packages.linux_6_2.perf
- linuxKernel.packages.linux_latest_libre.perf
- linuxKernel.packages.linux_libre.perf
- linuxKernel.packages.linux_lqx.perf
- linuxKernel.packages.linux_testing_bcachefs.perf
- linuxKernel.packages.linux_xanmod.perf
- linuxKernel.packages.linux_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_stable.perf)
- linuxKernel.packages.linux_zen.perf
- qtcreator
