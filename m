From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angrop: remove postPatch
Date: Sat, 05 Jun 2021 08:47:28 +0000
Message-ID: <125767.c855207549@nixpkgs.nixlore.dev>
In-Reply-To: <125767@nixpkgs.nixlore.dev>
References: <125767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125767#issuecomment-855207549
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125767` at d05bacf1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.angrop <https://gist.github.com/07d44ee602c2eac4dcd6817d6c623866>
- python39Packages.angrop <https://gist.github.com/36bb59c163535e6d6ad296da01e09a7a>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125767` at d05bacf1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.angrop
- python39Packages.angrop
