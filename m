From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: 3.1 -> 3.2
Date: Mon, 30 Aug 2021 16:22:03 +0000
Message-ID: <136182.c908483507@nixpkgs.nixlore.dev>
In-Reply-To: <136182@nixpkgs.nixlore.dev>
References: <136182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136182#issuecomment-908483507
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136182` at c5ce29fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.hid-nintendo
- linuxPackages_hardkernel_latest.hid-nintendo
- linuxPackages_testing_bcachefs.hid-nintendo

  2 packages failed to build:

- linuxPackages_4_4.hid-nintendo <https://gist.github.com/7c9fac8eb139d99610d77fe8ba4848ad>
- linuxPackages_4_9.hid-nintendo <https://gist.github.com/9b335e42d685ed6ae80304d3b3369253>

  2 packages skipped due to time constraints:

- linuxPackages-libre.hid-nintendo
- linuxPackages_xanmod.hid-nintendo

  12 packages built successfully:

- linuxPackages.hid-nintendo (linuxPackages_5_10.hid-nintendo)
- linuxPackages_4_14.hid-nintendo
- linuxPackages_4_14_hardened.hid-nintendo
- linuxPackages_4_19.hid-nintendo
- linuxPackages_4_19_hardened.hid-nintendo
- linuxPackages_hardened.hid-nintendo (linuxPackages_5_10_hardened.hid-nintendo)
- linuxPackages_5_13.hid-nintendo (linuxPackages_latest.hid-nintendo)
- linuxPackages_5_4.hid-nintendo
- linuxPackages_5_4_hardened.hid-nintendo
- linuxPackages_latest-libre.hid-nintendo
- linuxPackages_lqx.hid-nintendo
- linuxPackages_zen.hid-nintendo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
