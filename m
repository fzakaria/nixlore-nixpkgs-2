From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flynt: init at 0.66
Date: Thu, 09 Sep 2021 12:57:26 +0000
Message-ID: <137177.c916067132@nixpkgs.nixlore.dev>
In-Reply-To: <137177@nixpkgs.nixlore.dev>
References: <137177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137177#issuecomment-916067132
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137177` at 47112f1a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.flynt <https://gist.github.com/7aa96fb4b6c0d8521cae6ec8ddd454c8>
- python39Packages.flynt <https://gist.github.com/b386fa4e816ff35634f1dfc6e5c91f4f>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137177` at 47112f1a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.flynt <https://gist.github.com/fb7ee9993f666e4bab7453bda0dc3f3e>
- python39Packages.flynt <https://gist.github.com/3190a70636fe0ca57fab585bc1267097>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
