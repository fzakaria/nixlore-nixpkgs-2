From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.mauikit: 2.0.1 -> 2.0.2
Date: Sat, 25 Sep 2021 18:56:25 +0000
Message-ID: <139455.c927167958@nixpkgs.nixlore.dev>
In-Reply-To: <139455@nixpkgs.nixlore.dev>
References: <139455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139455#issuecomment-927167958
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139455` at fd08bea7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- libsForQt512.mauikit <https://gist.github.com/3fc57aeae19578915cdc92a269c26a6d>
- libsForQt512.mauikit-filebrowsing <https://gist.github.com/0e6f9193754cf3acb947e57d83376197>
- libsForQt514.mauikit <https://gist.github.com/2b6977ffb54dede76a6adb35234c1619>

  1 package skipped due to time constraints:

- libsForQt514.mauikit-filebrowsing

  3 packages built successfully:

- index-fm
- libsForQt5.mauikit (libsForQt515.mauikit ,plasma5Packages.mauikit)
- libsForQt5.mauikit-filebrowsing (libsForQt515.mauikit-filebrowsing ,plasma5Packages.mauikit-filebrowsing)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
