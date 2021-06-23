From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimageformats: enable AVIF support
Date: Wed, 23 Jun 2021 03:35:10 +0000
Message-ID: <127862.c866495895@nixpkgs.nixlore.dev>
In-Reply-To: <127862@nixpkgs.nixlore.dev>
References: <127862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127862#issuecomment-866495895
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127862` at 69d94450 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kimageformats <https://gist.github.com/45b96e29fd0c12d57b5794c0cd2e989b>

  3 packages built successfully:

- libsForQt5.kimageformats (libsForQt515.kimageformats ,plasma5Packages.kimageformats)
- libsForQt514.kimageformats
- photoqt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127862` at 69d94450 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kimageformats <https://gist.github.com/fc1f2518b6f9f251d6c6c2127a7cce9e>

  3 packages built successfully:

- libsForQt5.kimageformats (libsForQt515.kimageformats ,plasma5Packages.kimageformats)
- libsForQt514.kimageformats
- photoqt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
