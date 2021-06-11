From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.0-rc6 -> 2.1.0-rc7
Date: Fri, 11 Jun 2021 09:44:03 +0000
Message-ID: <126570.c859454150@nixpkgs.nixlore.dev>
In-Reply-To: <126570@nixpkgs.nixlore.dev>
References: <126570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126570#issuecomment-859454150
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126570` at a9ee2c94 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_testing_bcachefs.zfsUnstable

  1 package failed to build:

- linuxPackages_zen.zfsUnstable <https://gist.github.com/b85a5d18fea8567bf6cdad1c37928c35>

  6 packages skipped due to time constraints:

- linuxPackages-libre.zfsUnstable
- linuxPackages_4_4.zfsUnstable
- linuxPackages_4_9.zfsUnstable
- linuxPackages_latest-libre.zfsUnstable
- linuxPackages_lqx.zfsUnstable
- linuxPackages_xanmod.zfsUnstable

  8 packages built successfully:

- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable)
- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_19.zfsUnstable
- linuxPackages_5_12.zfsUnstable (linuxPackages_latest.zfsUnstable)
- linuxPackages_5_4.zfsUnstable
- linuxPackages_hardened.zfsUnstable
- linuxPackages_latest_hardened.zfsUnstable
- zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
