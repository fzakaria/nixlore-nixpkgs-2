From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: Update alicloud to v1.133.0
Date: Mon, 30 Aug 2021 09:04:57 +0000
Message-ID: <136149.c908173551@nixpkgs.nixlore.dev>
In-Reply-To: <136149@nixpkgs.nixlore.dev>
References: <136149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136149#issuecomment-908173551
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136149` at 6ceaf2f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- terraform-full <https://gist.github.com/d7191878e58a4496eb5aacf2ebd6f1e9>
- terraform-providers.alicloud <https://gist.github.com/873478be8b4fe02ed06faa49248aae57>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136149` at 6ceaf2f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- terraform-full <https://gist.github.com/247af63b1a0e45adb111a1833b8d9a89>
- terraform-providers.alicloud <https://gist.github.com/4c99fd82f2645c0b914931cf88358953>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
