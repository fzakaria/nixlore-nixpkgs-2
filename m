From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] belr: 4.3.2 -> 4.4.34
Date: Mon, 22 Mar 2021 19:02:41 +0000
Message-ID: <117262.c804317086@nixpkgs.nixlore.dev>
In-Reply-To: <117262@nixpkgs.nixlore.dev>
References: <117262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117262#issuecomment-804317086
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117262` at 64894a60 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- liblinphone <https://gist.github.com/6635006a4bec0bcff7c20637582523f5>
- linphone <https://gist.github.com/428dc0427cedcfda9a3fb206ba201686>

  2 packages built successfully:

- belcard
- belr

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117262` at 64894a60 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- belcard
- belr
- liblinphone
- linphone
