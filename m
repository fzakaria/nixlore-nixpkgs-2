From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 20.10.8 -> 20.10.9
Date: Mon, 04 Oct 2021 20:31:00 +0000
Message-ID: <140520.c933832413@nixpkgs.nixlore.dev>
In-Reply-To: <140520@nixpkgs.nixlore.dev>
References: <140520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140520#issuecomment-933832413
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140520` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- fn-cli
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  9 packages built:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-client
- docker-gc
- grype
- nvidia-docker
- out-of-tree
- pipework
- tarsum
