From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.praw: 7.3.0 -> 7.4.0
Date: Sat, 31 Jul 2021 09:10:46 +0000
Message-ID: <132196.c890316675@nixpkgs.nixlore.dev>
In-Reply-To: <132196@nixpkgs.nixlore.dev>
References: <132196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132196#issuecomment-890316675
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132196` at 80956269 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/0eb56a3890f3d8b0f48a8dd81d8a792e>
- python38Packages.sopel <https://gist.github.com/863db8dc46a8a427e1e935a3ed76fae5>
- python39Packages.sopel <https://gist.github.com/d86ad3f8c7f6d95bd1f6ad78df68cc82>

  3 packages built successfully:

- giara
- python38Packages.praw
- python39Packages.praw

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
