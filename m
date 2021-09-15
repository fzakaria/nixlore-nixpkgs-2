From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtstyleplugin-kvantum: 0.20.1 -> 0.20.2
Date: Wed, 15 Sep 2021 15:45:33 +0000
Message-ID: <138019.c920138259@nixpkgs.nixlore.dev>
In-Reply-To: <138019@nixpkgs.nixlore.dev>
References: <138019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138019#issuecomment-920138259
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138019` at f3e45d94 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsForQt512.qtstyleplugin-kvantum <https://gist.github.com/7a59234850d8f7eb83de8c4b21440322>
- libsForQt514.qtstyleplugin-kvantum <https://gist.github.com/32b52c91ecc2540a536e8a1910960b69>

  1 package built successfully:

- libsForQt5.qtstyleplugin-kvantum (libsForQt515.qtstyleplugin-kvantum ,plasma5Packages.qtstyleplugin-kvantum)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138019` at f3e45d94 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- libsForQt512.qtstyleplugin-kvantum <https://gist.github.com/bdc1a7983c403f34fb05ff9afd7c1c2e>
- libsForQt514.qtstyleplugin-kvantum <https://gist.github.com/aebf8092b7cdc57229c5b2850b15b14e>

  1 package built successfully:

- libsForQt5.qtstyleplugin-kvantum (libsForQt515.qtstyleplugin-kvantum ,plasma5Packages.qtstyleplugin-kvantum)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
