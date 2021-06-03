From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_9, linuxPackages.openafs_1_9: 1.9.0 -> 1.9.1
Date: Thu, 03 Jun 2021 17:19:10 +0000
Message-ID: <125525.c854043070@nixpkgs.nixlore.dev>
In-Reply-To: <125525@nixpkgs.nixlore.dev>
References: <125525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125525#issuecomment-854043070
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125525` at 5f394e5e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.openafs_1_9
- linuxPackages_hardkernel_latest.openafs_1_9
- linuxPackages_testing_bcachefs.openafs_1_9

  4 packages failed to build:

- linuxPackages_4_9.openafs_1_9 <https://gist.github.com/ae82c25c4fb5865785d1c71cd475271d>
- linuxPackages_hardened.openafs_1_9 <https://gist.github.com/5f1e059a690bbc40d95e2207d92a5768>
- linuxPackages_latest_hardened.openafs_1_9 <https://gist.github.com/dd68d10ba434f1cfd25d7f9e865123ee>
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/96929cd51c18f5878fb273bb32f46939>

  10 packages skipped due to time constraints:

- linuxPackages-libre.openafs_1_9
- linuxPackages.openafs_1_9 (linuxPackages_5_10.openafs_1_9)
- linuxPackages_4_19.openafs_1_9
- linuxPackages_4_4.openafs_1_9
- linuxPackages_5_11.openafs_1_9
- linuxPackages_5_12.openafs_1_9 (linuxPackages_latest.openafs_1_9)
- linuxPackages_5_4.openafs_1_9
- linuxPackages_latest-libre.openafs_1_9
- linuxPackages_lqx.openafs_1_9
- linuxPackages_zen.openafs_1_9

  2 packages built successfully:

- linuxPackages_4_14.openafs_1_9
- openafs_1_9

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
