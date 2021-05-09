From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sndio: 1.7.0 -> 1.8.0
Date: Sun, 09 May 2021 14:56:56 +0000
Message-ID: <122352.c835822825@nixpkgs.nixlore.dev>
In-Reply-To: <122352@nixpkgs.nixlore.dev>
References: <122352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122352#issuecomment-835822825
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122352` at 2ca60608 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- yuzu-ea <https://gist.github.com/5bb421e5f4de6e1e6ad8321a247fb738>
- yuzu-mainline <https://gist.github.com/280f2020136564dba850ba9283b6768f>

  3 packages built successfully:

- aucatctl
- sndio
- waybar

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122352` at 2ca60608 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- aucatctl
- lutris
- lutris-free
- sndio
- waybar
- yuzu-ea
- yuzu-mainline
