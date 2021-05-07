From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dask-image ignore more flake8 failures
Date: Fri, 07 May 2021 21:34:00 +0000
Message-ID: <122101.c834795429@nixpkgs.nixlore.dev>
In-Reply-To: <122101@nixpkgs.nixlore.dev>
References: <122101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122101#issuecomment-834795429
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122101` at 7ccaa52d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dask-image <https://gist.github.com/dbe83b92fb5aa18965b5113717512cba>
- python39Packages.dask-image <https://gist.github.com/5e000fa13931cd7b83575bd5c4d35d4d>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122101` at 7ccaa52d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.dask-image
- python39Packages.dask-image
