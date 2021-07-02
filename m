From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4est, p4est-sc: mpi/pthread additions
Date: Fri, 02 Jul 2021 09:26:44 +0000
Message-ID: <128863.c872857105@nixpkgs.nixlore.dev>
In-Reply-To: <128863@nixpkgs.nixlore.dev>
References: <128863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128863#issuecomment-872857105
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128863` at 566964a2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- p4est <https://gist.github.com/a0186c3fb4211b77958e544f474621a4>
- p4est-dbg <https://gist.github.com/215a5a042e45e456bcd810a78437e63d>
- p4est-sc <https://gist.github.com/e35f7a6894e11225bb02008c17173f7d>
- p4est-sc-dbg <https://gist.github.com/a4208be2313f70460a10d2cc2d2589ec>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
