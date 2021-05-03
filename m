From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix build by allowing newer versions of aniso8601
Date: Mon, 03 May 2021 06:40:17 +0000
Message-ID: <121537.c831055469@nixpkgs.nixlore.dev>
In-Reply-To: <121537@nixpkgs.nixlore.dev>
References: <121537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121537#issuecomment-831055469
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121537` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.fastapi
- python38Packages.starlette
- python39Packages.fastapi
- python39Packages.starlette

  2 packages built:

- python38Packages.graphene
- python39Packages.graphene
