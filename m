From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: pass version to ldflags
Date: Tue, 02 Aug 2022 20:54:07 +0000
Message-ID: <177560.c1203204433@nixpkgs.nixlore.dev>
In-Reply-To: <177560@nixpkgs.nixlore.dev>
References: <177560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177560#issuecomment-1203204433
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 177560` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  9 packages built:

- charliecloud
- docker (docker_20_10)
- docker-buildx
- docker-client
- docker-gc
- fn-cli
- nvidia-docker
- out-of-tree
- pipework
