From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.mauikit: 1.2.2 -> 2.0.1
Date: Wed, 15 Sep 2021 14:00:06 +0000
Message-ID: <137959.c920045298@nixpkgs.nixlore.dev>
In-Reply-To: <137959@nixpkgs.nixlore.dev>
References: <137959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137959#issuecomment-920045298
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137959` at e02b7478 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- libsForQt512.mauikit <https://gist.github.com/a1cc9db307de4d6301019665809fb011>
- libsForQt512.mauikit-filebrowsing <https://gist.github.com/8a4d9aa4c7421143f356e0b9e826a443>
- libsForQt514.mauikit <https://gist.github.com/522f95e7b6722d8241b1a39da731e07c>

  1 package skipped due to time constraints:

- libsForQt514.mauikit-filebrowsing

  3 packages built successfully:

- index-fm
- libsForQt5.mauikit (libsForQt515.mauikit ,plasma5Packages.mauikit)
- libsForQt5.mauikit-filebrowsing (libsForQt515.mauikit-filebrowsing ,plasma5Packages.mauikit-filebrowsing)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
