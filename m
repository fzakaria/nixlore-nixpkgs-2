From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typer: 0.3.2 -> 0.4.0
Date: Mon, 30 Aug 2021 12:14:26 +0000
Message-ID: <136159.c908292202@nixpkgs.nixlore.dev>
In-Reply-To: <136159@nixpkgs.nixlore.dev>
References: <136159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136159#issuecomment-908292202
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136159` at 3c190ee2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  1 package failed to build:

- markdown-anki-decks <https://gist.github.com/1e63936b3dc1bd2c15a829aaa7c0acc6>

  1 package skipped due to time constraints:

- python39Packages.teslajsonpy

  7 packages built successfully:

- python38Packages.authcaptureproxy
- python38Packages.pathy
- python38Packages.teslajsonpy
- python38Packages.typer
- python39Packages.authcaptureproxy
- python39Packages.pathy
- python39Packages.typer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136159` at 3c190ee2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python38Packages.spacy <https://gist.github.com/df7d1a6c60ca4f2fa30456b50bc53a07>
- python38Packages.textacy <https://gist.github.com/badd82303eadb5027c324a46f3781aca>
- python39Packages.spacy <https://gist.github.com/7175bb2dc0c97f2f8455298c5569afd5>
- python39Packages.spacy-transformers <https://gist.github.com/a884403e691eef8bd3b731cbccb75f8c>
- python39Packages.textacy <https://gist.github.com/81c44cd9da7ea4266a32e3465cb685ce>

  2 packages skipped due to time constraints:

- python38Packages.spacy-transformers
- python39Packages.teslajsonpy

  8 packages built successfully:

- markdown-anki-decks
- python38Packages.authcaptureproxy
- python38Packages.pathy
- python38Packages.teslajsonpy
- python38Packages.typer
- python39Packages.authcaptureproxy
- python39Packages.pathy
- python39Packages.typer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
