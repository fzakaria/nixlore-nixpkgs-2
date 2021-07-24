From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: 1.0.0-alpha.1 -> 1.0.0-alpha.2
Date: Sat, 24 Jul 2021 17:16:10 +0000
Message-ID: <131276.c886082446@nixpkgs.nixlore.dev>
In-Reply-To: <131276@nixpkgs.nixlore.dev>
References: <131276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131276#issuecomment-886082446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131276` at c6e18173 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- gnome.gnome-todo <https://gist.github.com/a2873cf4f3e708868f393774f39ebc5c>
- kooha <https://gist.github.com/beec4f9909731d2a56a02011c054c076>
- libadwaita <https://gist.github.com/7eb150caa8c5669362315ee2c706b752>
- mousai <https://gist.github.com/a75a71ee2066ef0cb4f036cfff05533d>
- notejot <https://gist.github.com/1fa045bb3d7184c3599c7c620ca2afb5>
- shortwave <https://gist.github.com/a8a51600b61928969c5f07cf45fbc1d7>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
