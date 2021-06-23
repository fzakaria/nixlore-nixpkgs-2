From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ipfs:_0.8.0_=E2=86=92_0.9.0?=
Date: Wed, 23 Jun 2021 06:51:47 +0000
Message-ID: <127871.c866578020@nixpkgs.nixlore.dev>
In-Reply-To: <127871@nixpkgs.nixlore.dev>
References: <127871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127871#issuecomment-866578020
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127871` at d96ccfaf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.ipfshttpclient <https://gist.github.com/787cdd3d87670b80a6c18ec5f094193a>
- python39Packages.ipfshttpclient <https://gist.github.com/853e46364d7de38bdfecf5d2016404f6>

  1 package built successfully:

- ipfs

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127871` at d96ccfaf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.ipfshttpclient <https://gist.github.com/edf2fc050d541f3a8436121a4e38a563>
- python39Packages.ipfshttpclient <https://gist.github.com/bdf373d77290469f2ed6847136694d50>

  1 package built successfully:

- ipfs

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
