From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dataclasses-json: 0.5.5 -> 0.5.6
Date: Wed, 15 Sep 2021 07:12:07 +0000
Message-ID: <137968.c919760266@nixpkgs.nixlore.dev>
In-Reply-To: <137968@nixpkgs.nixlore.dev>
References: <137968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137968#issuecomment-919760266
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137968` at f27bedec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- home-assistant <https://gist.github.com/c8acefd9f01735bb43ebeec896ddab64>
- sublime-music <https://gist.github.com/5a05a63ce2d4377a766d9b94b81d7671>

  6 packages built successfully:

- json-schema-for-humans (python39Packages.json-schema-for-humans)
- python38Packages.dataclasses-json
- python38Packages.json-schema-for-humans
- python38Packages.pysiaalarm
- python39Packages.dataclasses-json
- python39Packages.pysiaalarm

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137968` at f27bedec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- home-assistant <https://gist.github.com/64b434305a81787549af07d9e1ff0ea2>
- sublime-music <https://gist.github.com/95c32bb4e66a3584cd3c6e29ac40ad0a>

  6 packages built successfully:

- json-schema-for-humans (python39Packages.json-schema-for-humans)
- python38Packages.dataclasses-json
- python38Packages.json-schema-for-humans
- python38Packages.pysiaalarm
- python39Packages.dataclasses-json
- python39Packages.pysiaalarm

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
