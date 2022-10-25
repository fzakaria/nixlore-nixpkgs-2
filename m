From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: add python.interpreter to PATH
Date: Tue, 25 Oct 2022 22:45:16 +0000
Message-ID: <197730.c1291218474@nixpkgs.nixlore.dev>
In-Reply-To: <197730@nixpkgs.nixlore.dev>
References: <197730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197730#issuecomment-1291218474
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 197730` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.perf
- linuxKernel.packages.linux_4_14.perf
- linuxKernel.packages.linux_4_14_hardened.perf
- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_9.perf
- linuxPackages_4_14_hardened.perf
- linuxPackages_4_19_hardened.perf
- linuxPackages_hardkernel_latest.perf

  18 packages built:

- cargo-flamegraph
- linuxKernel.packages.linux_5_10.perf
- linuxPackages_5_10_hardened.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxPackages.perf (linuxKernel.packages.linux_5_15.perf ,linuxPackages_5_15_hardened.perf ,linuxPackages_hardened.perf)
- linuxKernel.packages.linux_5_19.perf (linuxKernel.packages.linux_5_19_hardened.perf)
- linuxKernel.packages.linux_5_4.perf
- linuxPackages_5_4_hardened.perf (linuxKernel.packages.linux_5_4_hardened.perf)
- linuxPackages_latest.perf (linuxKernel.packages.linux_6_0.perf)
- linuxPackages_latest-libre.perf (linuxKernel.packages.linux_latest_libre.perf)
- linuxPackages-libre.perf (linuxKernel.packages.linux_libre.perf)
- linuxPackages_lqx.perf (linuxKernel.packages.linux_lqx.perf)
- linuxPackages_testing_bcachefs.perf (linuxKernel.packages.linux_testing_bcachefs.perf)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_latest.perf)
- linuxPackages_xanmod_stable.perf (linuxKernel.packages.linux_xanmod_stable.perf)
- linuxPackages_xanmod_tt.perf (linuxKernel.packages.linux_xanmod_tt.perf)
- linuxPackages_zen.perf (linuxKernel.packages.linux_zen.perf)
- qtcreator
