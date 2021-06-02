From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box2d: fix hash
Date: Wed, 02 Jun 2021 01:39:41 +0000
Message-ID: <125310.c852644751@nixpkgs.nixlore.dev>
In-Reply-To: <125310@nixpkgs.nixlore.dev>
References: <125310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125310#issuecomment-852644751
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125310` at a84813e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  2 packages failed to build:

- box2d <https://gist.github.com/adab4df45929a2b801ead12c1f96a21a>
- tbe <https://gist.github.com/afc0339bb109dd48a06e35923000553c>

  6 packages skipped due to time constraints:

- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- unoconv

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125310` at a84813e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  2 packages failed to build:

- box2d <https://gist.github.com/c8d0f07a28d5e630d82ac4bcda7a0ca1>
- tbe <https://gist.github.com/08de90408f12810ff74e5915777dfba4>

  6 packages skipped due to time constraints:

- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- unoconv

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
