From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datasette: 0.57.1 -> 0.58.1
Date: Tue, 20 Jul 2021 03:50:38 +0000
Message-ID: <130685.c883029696@nixpkgs.nixlore.dev>
In-Reply-To: <130685@nixpkgs.nixlore.dev>
References: <130685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130685#issuecomment-883029696
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130685` at 7514a6cb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- datasette <https://gist.github.com/32dbac4c1ddc22ade11e134d9dc280e0> (python38Packages.datasette)
- python39Packages.datasette <https://gist.github.com/ff7aa871b309d002cd0a256e818c3b06>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130685` at 7514a6cb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- datasette (python38Packages.datasette)
- python39Packages.datasette
