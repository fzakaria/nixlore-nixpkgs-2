From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.minio: 7.0.2 -> 7.0.3
Date: Sun, 06 Jun 2021 13:02:34 +0000
Message-ID: <125937.c855395836@nixpkgs.nixlore.dev>
In-Reply-To: <125937@nixpkgs.nixlore.dev>
References: <125937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125937#issuecomment-855395836
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125937` at d1bc2928 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.rl-coach <https://gist.github.com/eaf0be9538c10611911c949b60ab6088>
- python39Packages.rl-coach <https://gist.github.com/6ad5c4094987dc9032ef6972ed14d85c>

  30 packages built successfully:

- home-assistant
- python38Packages.karton-asciimagic
- python38Packages.karton-autoit-ripper
- python38Packages.karton-classifier
- python38Packages.karton-config-extractor
- python38Packages.karton-core
- python38Packages.karton-dashboard
- python38Packages.karton-mwdb-reporter
- python38Packages.karton-yaramatcher
- python38Packages.minio
- python39Packages.karton-asciimagic
- python39Packages.karton-autoit-ripper
- python39Packages.karton-classifier
- python39Packages.karton-config-extractor
- python39Packages.karton-core
- python39Packages.karton-dashboard
- python39Packages.karton-mwdb-reporter
- python39Packages.karton-yaramatcher
- python39Packages.minio
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
