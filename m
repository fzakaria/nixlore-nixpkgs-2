From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flask-jwt-extended: 4.2.1 -> 4.2.3
Date: Wed, 18 Aug 2021 20:08:33 +0000
Message-ID: <134634.c901396580@nixpkgs.nixlore.dev>
In-Reply-To: <134634@nixpkgs.nixlore.dev>
References: <134634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134634#issuecomment-901396580
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134634` at d47ec177 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.apache-airflow <https://gist.github.com/2c7784d429f14dc324b6b0f0395c8f38>
- python39Packages.apache-airflow <https://gist.github.com/284273d11c2db76e21f178ed48d16cd2>

  1 package skipped due to time constraints:

- apache-airflow

  4 packages built successfully:

- python38Packages.flask-appbuilder
- python38Packages.flask-jwt-extended
- python39Packages.flask-appbuilder
- python39Packages.flask-jwt-extended

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134634` at d47ec177 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.apache-airflow <https://gist.github.com/9501dea56221cb32ff8c1958c5337195>
- python39Packages.apache-airflow <https://gist.github.com/d39be203bcff8a535400f0f4ecd9b45a>

  1 package skipped due to time constraints:

- apache-airflow

  4 packages built successfully:

- python38Packages.flask-appbuilder
- python38Packages.flask-jwt-extended
- python39Packages.flask-appbuilder
- python39Packages.flask-jwt-extended

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
