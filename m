From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apispec: 4.3.1 -> 4.4.1
Date: Fri, 14 May 2021 20:44:46 +0000
Message-ID: <123027.c841494449@nixpkgs.nixlore.dev>
In-Reply-To: <123027@nixpkgs.nixlore.dev>
References: <123027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123027#issuecomment-841494449
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123027` at 9d527ab3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- apache-airflow <https://gist.github.com/01dc718ca32db24c34ad657137d17faa>
- python38Packages.flask-appbuilder <https://gist.github.com/dafeff4826e353a78fa66a7fd7e0faca>
- python39Packages.flask-appbuilder <https://gist.github.com/78e9691d5a020e51062b3e7efa19138f>

  2 packages built successfully:

- python38Packages.apispec
- python39Packages.apispec

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123027` at 9d527ab3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- apache-airflow <https://gist.github.com/7d67589c10b35545ddae11be76c2f2ef>
- python38Packages.flask-appbuilder <https://gist.github.com/21f198697d950b4a4772927120607765>
- python39Packages.flask-appbuilder <https://gist.github.com/45d6729d0ca5da78ba5c51dc597a096f>

  2 packages built successfully:

- python38Packages.apispec
- python39Packages.apispec

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
