From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreterminal: init at 4.2.0
Date: Tue, 20 Jul 2021 10:29:30 +0000
Message-ID: <130737.c883283749@nixpkgs.nixlore.dev>
In-Reply-To: <130737@nixpkgs.nixlore.dev>
References: <130737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130737#issuecomment-883283749
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130737` at 2c7919b8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- coreterminal <https://gist.github.com/7cb48b30a470ac331177602b59a7aa7d>
- libcprime <https://gist.github.com/e854f60661dcec251a0dc34373018a85>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130737` at 9354c2ff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- coreterminal
- libcprime
