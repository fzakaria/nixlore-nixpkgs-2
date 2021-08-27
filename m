From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flask-jwt-extended: 4.2.3 -> 4.3.0
Date: Fri, 27 Aug 2021 10:15:45 +0000
Message-ID: <135868.c907092732@nixpkgs.nixlore.dev>
In-Reply-To: <135868@nixpkgs.nixlore.dev>
References: <135868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135868#issuecomment-907092732
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135868` at 12b64605 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.apache-airflow <https://gist.github.com/7ae80095731eff9378f8ed764fb2267f>
- python39Packages.apache-airflow <https://gist.github.com/3acf451cb7b664e56b3907c84b2a8c07>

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

Result of `nixpkgs-review pr 135868` at 12b64605 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.apache-airflow <https://gist.github.com/370c0a52b59c71943361886c225e527f>
- python39Packages.apache-airflow <https://gist.github.com/724c1dc3585252d4c5199502d4d23358>

  1 package skipped due to time constraints:

- apache-airflow

  4 packages built successfully:

- python38Packages.flask-appbuilder
- python38Packages.flask-jwt-extended
- python39Packages.flask-appbuilder
- python39Packages.flask-jwt-extended

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
