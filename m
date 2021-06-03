From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: setuptools_scm -> setuptools-scm
Date: Thu, 03 Jun 2021 10:39:40 +0000
Message-ID: <125477.c853772101@nixpkgs.nixlore.dev>
In-Reply-To: <125477@nixpkgs.nixlore.dev>
References: <125477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125477#issuecomment-853772101
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125477` at 1bd18da7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dyndnsc <https://gist.github.com/9f52992517b2bae32c44d568ae7c6a1d>
- python38Packages.pytest-console-scripts <https://gist.github.com/61315c4952e85f42b9b77e9981873fe6>
- python39Packages.pytest-console-scripts <https://gist.github.com/05992c434914d7f7a25efb26773cbe20>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125477` at 1bd18da7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dyndnsc <https://gist.github.com/1613fb7e65ba3105e3ae08076536b325>
- python38Packages.pytest-console-scripts <https://gist.github.com/34288ead06e6f6aaee4cf1347265df6a>
- python39Packages.pytest-console-scripts <https://gist.github.com/b79e9e45ace03cf9e8cf7c1af777cd07>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
