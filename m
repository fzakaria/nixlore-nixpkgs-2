From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf-linux: clean up code
Date: Tue, 15 Nov 2022 15:07:42 +0000
Message-ID: <201311.c1315445111@nixpkgs.nixlore.dev>
In-Reply-To: <201311@nixpkgs.nixlore.dev>
References: <201311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201311#issuecomment-1315445111
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 201311` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.perf
- linuxKernel.packages.linux_4_14.perf
- linuxKernel.packages.linux_4_14_hardened.perf
- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19_hardened.perf

  14 packages built:

- cargo-flamegraph
- linuxKernel.packages.linux_5_10.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxKernel.packages.linux_5_15.perf (linuxKernel.packages.linux_5_15_hardened.perf ,linuxKernel.packages.linux_hardened.perf)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4_hardened.perf
- linuxKernel.packages.linux_6_0.perf (linuxKernel.packages.linux_6_0_hardened.perf)
- linuxKernel.packages.linux_latest_libre.perf
- linuxKernel.packages.linux_libre.perf
- linuxKernel.packages.linux_lqx.perf
- linuxKernel.packages.linux_testing_bcachefs.perf
- linuxKernel.packages.linux_xanmod.perf
- linuxKernel.packages.linux_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_stable.perf)
- linuxKernel.packages.linux_zen.perf
- qtcreator
