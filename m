From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: 20.10.7 -> 20.10.8
Date: Tue, 10 Aug 2021 11:10:26 +0000
Message-ID: <132717.c895940558@nixpkgs.nixlore.dev>
In-Reply-To: <132717@nixpkgs.nixlore.dev>
References: <132717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132717#issuecomment-895940558
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132717` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build:

- nixos-install-tools

  13 packages built:

- charliecloud
- containerd_1_4
- docker (docker-edge ,docker_20_10)
- docker-client
- docker-gc
- fn-cli
- grype
- nvidia-docker
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker
- tarsum
