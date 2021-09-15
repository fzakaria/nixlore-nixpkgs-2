From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.python-sql: 1.2.2 -> 1.3.0
Date: Wed, 15 Sep 2021 09:22:43 +0000
Message-ID: <137980.c919850972@nixpkgs.nixlore.dev>
In-Reply-To: <137980@nixpkgs.nixlore.dev>
References: <137980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137980#issuecomment-919850972
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137980` at 8d927bf0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.trytond <https://gist.github.com/75b00fb11cf0b27f37904fc6f9fa9d15>
- trytond <https://gist.github.com/5c519bf62eea421382dcf50e7bac758d> (python39Packages.trytond)

  2 packages built successfully:

- python38Packages.python-sql
- python39Packages.python-sql

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137980` at 8d927bf0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.trytond <https://gist.github.com/3a36314ccba19caff870fc2bb27b3317>
- trytond <https://gist.github.com/3c4d9d65234c6411b808505c7ea61029> (python39Packages.trytond)

  2 packages built successfully:

- python38Packages.python-sql
- python39Packages.python-sql

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
