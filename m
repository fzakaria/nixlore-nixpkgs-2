From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR21: 21.3.8.23 -> 21.3.8.24
Date: Sun, 06 Jun 2021 08:11:42 +0000
Message-ID: <125912.c855358542@nixpkgs.nixlore.dev>
In-Reply-To: <125912@nixpkgs.nixlore.dev>
References: <125912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125912#issuecomment-855358542
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125912` at 292122bb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wings <https://gist.github.com/fda25db62562ac9e86828013af6fd8c7>

  3 packages built successfully:

- erlangR21
- lfe (lfe_1_3)
- yaws

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125912` at 292122bb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- erlangR21
- lfe (lfe_1_3)
- wings
- yaws
