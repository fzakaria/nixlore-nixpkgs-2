From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 0.16.1.0 -> 0.16.2.1
Date: Sun, 09 May 2021 13:17:02 +0000
Message-ID: <122335.c835806495@nixpkgs.nixlore.dev>
In-Reply-To: <122335@nixpkgs.nixlore.dev>
References: <122335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122335#issuecomment-835806495
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122335` at eced46fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pipx <https://gist.github.com/1e7ab2db37990fc250165ede5ba4f4db>
- python39Packages.pipx <https://gist.github.com/1238cfca92ede4864fede41d05edbe38>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122335` at eced46fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pipx <https://gist.github.com/b81ac8155ed3a5dade0a7c235a293ab1>
- python39Packages.pipx <https://gist.github.com/beb1836084396c59a582f1c7de4118a5>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
