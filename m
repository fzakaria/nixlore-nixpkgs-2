From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.x509: 0.11.2 -> 0.12.0
Date: Sun, 18 Apr 2021 13:13:17 +0000
Message-ID: <119794.c821989843@nixpkgs.nixlore.dev>
In-Reply-To: <119794@nixpkgs.nixlore.dev>
References: <119794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119794#issuecomment-821989843
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119794` at ca524c6a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jackline <https://gist.github.com/9786a14e56d143d045674635c35d71c5>

  1 package built successfully:

- dune-release

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119794` at ca524c6a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dune-release
- jackline
