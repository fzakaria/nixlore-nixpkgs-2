From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 5.11 -> 5.12
Date: Mon, 26 Apr 2021 19:13:31 +0000
Message-ID: <120769.c827080455@nixpkgs.nixlore.dev>
In-Reply-To: <120769@nixpkgs.nixlore.dev>
References: <120769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120769#issuecomment-827080455
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120769` at 86f1c0fb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- gcl_2_6_13_pre
- libabigail
- strace

--------

Result of `nixpkgs-review pr 120769` at 86f1c0fb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gcl_2_6_13_pre <https://gist.github.com/cc87d816c4a542bfed809051deac1cf6>

  2 packages built successfully:

- libabigail
- strace

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
