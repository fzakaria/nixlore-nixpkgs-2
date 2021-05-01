From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.autopep8: 1.5.6 -> 1.5.7
Date: Sat, 01 May 2021 08:55:31 +0000
Message-ID: <121370.c830583762@nixpkgs.nixlore.dev>
In-Reply-To: <121370@nixpkgs.nixlore.dev>
References: <121370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121370#issuecomment-830583762
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121370` at 665b014e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.rl-coach
- python39Packages.rl-coach

  6 packages failed to build:

- python39Packages.pyls-black <https://gist.github.com/fae6c86fca3951375530d636fd6d59ff>
- python39Packages.pyls-isort <https://gist.github.com/98fe3d35b37c764542e051669231db24>
- python39Packages.pyls-mypy <https://gist.github.com/2f829883f42a0e1b8ddf9dd7d88cb90f>
- python39Packages.pyls-spyder <https://gist.github.com/200b2948c1727ceef98dc4bbe75bb1f1>
- python39Packages.python-language-server <https://gist.github.com/1ecb4b1462e6b26997212bdd53c1364d>
- python39Packages.spyder <https://gist.github.com/1b65ed6eb3c02d5c1d7cc264a519cef4>

  16 packages built successfully:

- cmake-format
- patroni
- python38Packages.autopep8
- python38Packages.django_silk
- python38Packages.kubernetes
- python38Packages.openshift
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-language-server
- spyder (python38Packages.spyder)
- python39Packages.autopep8
- python39Packages.django_silk
- python39Packages.kubernetes
- python39Packages.openshift

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121370` at 665b014e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.rl-coach
- python39Packages.rl-coach

  6 packages failed to build:

- python39Packages.pyls-black <https://gist.github.com/da4ce39bbc6f4db720b8124767de7ebd>
- python39Packages.pyls-isort <https://gist.github.com/e4ebab31bf5ec4f3f6a9090a6473ac02>
- python39Packages.pyls-mypy <https://gist.github.com/5910a82bcdabda2e0313b3b888185331>
- python39Packages.pyls-spyder <https://gist.github.com/693c27126b0152e960d71c4e61e4c80d>
- python39Packages.python-language-server <https://gist.github.com/847c37d7e06aad85802d34a2e761cc51>
- python39Packages.spyder <https://gist.github.com/95029fe16962a08719bfd535689f0488>

  16 packages built successfully:

- cmake-format
- patroni
- python38Packages.autopep8
- python38Packages.django_silk
- python38Packages.kubernetes
- python38Packages.openshift
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-language-server
- spyder (python38Packages.spyder)
- python39Packages.autopep8
- python39Packages.django_silk
- python39Packages.kubernetes
- python39Packages.openshift

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121370` at 665b014e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python38Packages.rl-coach
- python39Packages.pyls-black
- python39Packages.pyls-isort
- python39Packages.pyls-mypy
- python39Packages.pyls-spyder
- python39Packages.python-language-server
- python39Packages.rl-coach
- python39Packages.spyder

  1 package skipped due to time constraints:

- spyder (python38Packages.spyder)

  15 packages built successfully:

- cmake-format
- patroni
- python38Packages.autopep8
- python38Packages.django_silk
- python38Packages.kubernetes
- python38Packages.openshift
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-language-server
- python39Packages.autopep8
- python39Packages.django_silk
- python39Packages.kubernetes
- python39Packages.openshift
