From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lime: 4.5.14 -> 5.0.0
Date: Sun, 01 Aug 2021 10:09:38 +0000
Message-ID: <132293.c890489205@nixpkgs.nixlore.dev>
In-Reply-To: <132293@nixpkgs.nixlore.dev>
References: <132293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132293#issuecomment-890489205
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132293` at 61a014cd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- liblinphone <https://gist.github.com/1f7598cafa714125ce2ee6f7d7cadd92>
- lime <https://gist.github.com/6387f6c9cbd8735955fa31e9a65f5520>
- linphone <https://gist.github.com/6756a98799fec3bf03a2886d5a6b82f2>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132293` at 61a014cd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- liblinphone
- lime
- linphone
