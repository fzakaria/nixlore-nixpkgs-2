From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.qtserialbus: 5.15
Date: Thu, 19 Aug 2021 07:57:42 +0000
Message-ID: <134711.c901694880@nixpkgs.nixlore.dev>
In-Reply-To: <134711@nixpkgs.nixlore.dev>
References: <134711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134711#issuecomment-901694880
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134711` at 10375f0a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- qt514.qtserialbus <https://gist.github.com/0e831538a4003a3c588b15d6c4eea828> (libsForQt514.qtserialbus)

  1 package built successfully:

- qt5.qtserialbus (libsForQt5.qtserialbus ,qt515.qtserialbus)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134711` at 2cfd4324 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qt5.qtserialbus (libsForQt5.qtserialbus ,qt515.qtserialbus)
