From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] libsForQt5.kimageformats: fix CVE-2021-36083
Date: Wed, 14 Jul 2021 09:04:40 +0000
Message-ID: <130155.c879725208@nixpkgs.nixlore.dev>
In-Reply-To: <130155@nixpkgs.nixlore.dev>
References: <130155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130155#issuecomment-879725208
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130155` at 07b2b092 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kimageformats <https://gist.github.com/2d121a29c8041b94dc08c26ff5da5716>

  3 packages built successfully:

- libsForQt5.kimageformats (libsForQt515.kimageformats ,plasma5Packages.kimageformats)
- libsForQt514.kimageformats
- photoqt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130155` at 07b2b092 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kimageformats <https://gist.github.com/994d5ef505b8408648ece04fc2def6db>

  3 packages built successfully:

- libsForQt5.kimageformats (libsForQt515.kimageformats ,plasma5Packages.kimageformats)
- libsForQt514.kimageformats
- photoqt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
