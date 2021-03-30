From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto: allow compiling with ocaml-freestanding
Date: Tue, 30 Mar 2021 14:26:46 +0000
Message-ID: <118062.c810306348@nixpkgs.nixlore.dev>
In-Reply-To: <118062@nixpkgs.nixlore.dev>
References: <118062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118062#issuecomment-810306348
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118062` at 318d98aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jackline <https://gist.github.com/5e7611372940303cbddf9aad09089d96>

  1 package built successfully:

- dune-release

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118062` at 318d98aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dune-release
- jackline
