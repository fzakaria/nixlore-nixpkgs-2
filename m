From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 1.0.9 -> 1.0.13
Date: Mon, 17 May 2021 10:00:08 +0000
Message-ID: <123327.c842192373@nixpkgs.nixlore.dev>
In-Reply-To: <123327@nixpkgs.nixlore.dev>
References: <123327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123327#issuecomment-842192373
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123327` at a79be6b2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- apache-airflow <https://gist.github.com/b3e3b8b99f15306ac20f5e4b6ac4acc3>
- home-assistant

  7 packages built successfully:

- python38Packages.croniter
- python38Packages.privacyidea
- python38Packages.python-miio
- python39Packages.croniter
- python39Packages.privacyidea
- python39Packages.python-miio
- safeeyes

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123327` at a79be6b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apache-airflow <https://gist.github.com/5a6eec8eb890fd6b424d978e09188783>

  8 packages built successfully:

- home-assistant
- python38Packages.croniter
- python38Packages.privacyidea
- python38Packages.python-miio
- python39Packages.croniter
- python39Packages.privacyidea
- python39Packages.python-miio
- safeeyes

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
