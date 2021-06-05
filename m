From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lttng-modules: 2.10.5 -> 2.12.6
Date: Sat, 05 Jun 2021 17:23:01 +0000
Message-ID: <125797.c855269741@nixpkgs.nixlore.dev>
In-Reply-To: <125797@nixpkgs.nixlore.dev>
References: <125797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125797#issuecomment-855269741
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125797` at 1f055097 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.lttng-modules
- linuxPackages_hardkernel_latest.lttng-modules
- linuxPackages_testing_bcachefs.lttng-modules

  2 packages failed to build:

- linuxPackages_4_4.lttng-modules <https://gist.github.com/17c0806e8cd31009a32d0eac60ae82f2>
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/228082c3bc5b5132e7090168aacc4e20>

  2 packages skipped due to time constraints:

- linuxPackages-libre.lttng-modules
- linuxPackages_4_9.lttng-modules

  11 packages built successfully:

- linuxPackages.lttng-modules (linuxPackages_5_10.lttng-modules)
- linuxPackages_4_14.lttng-modules
- linuxPackages_4_19.lttng-modules
- linuxPackages_5_11.lttng-modules
- linuxPackages_5_12.lttng-modules (linuxPackages_latest.lttng-modules)
- linuxPackages_5_4.lttng-modules
- linuxPackages_hardened.lttng-modules
- linuxPackages_latest-libre.lttng-modules
- linuxPackages_latest_hardened.lttng-modules
- linuxPackages_lqx.lttng-modules
- linuxPackages_zen.lttng-modules

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
