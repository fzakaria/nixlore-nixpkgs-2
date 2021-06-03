From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wallbox: init at 0.4.4
Date: Thu, 03 Jun 2021 12:09:06 +0000
Message-ID: <125482.c853819847@nixpkgs.nixlore.dev>
In-Reply-To: <125482@nixpkgs.nixlore.dev>
References: <125482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125482#issuecomment-853819847
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125482` at 34dc7840 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.wallbox
- python39Packages.wallbox

--------

Result of `nixpkgs-review pr 125482` at 34dc7840 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.wallbox <https://gist.github.com/61843a2ff2222e9551f00296a2165c94>
- python39Packages.wallbox <https://gist.github.com/f91a3a42072a77187c3f1533e9266e1a>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
