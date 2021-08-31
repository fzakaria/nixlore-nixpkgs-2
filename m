From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: 5.0.8 -> 5.1.2
Date: Tue, 31 Aug 2021 00:04:06 +0000
Message-ID: <136190.c908789839@nixpkgs.nixlore.dev>
In-Reply-To: <136190@nixpkgs.nixlore.dev>
References: <136190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136190#issuecomment-908789839
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136190` at 284e5525 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ansible-lint <https://gist.github.com/83ee0a069b3bfd28fd15732f98d5648d> (python39Packages.ansible-lint)
- python38Packages.ansible-lint <https://gist.github.com/1950389e68dc1fb83bfc34ee3782ec39>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136190` at 284e5525 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ansible-lint <https://gist.github.com/6c6cecd3647beedc99466548400eb9a2> (python39Packages.ansible-lint)
- python38Packages.ansible-lint <https://gist.github.com/0acca9caa6a67579124c188779215357>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
