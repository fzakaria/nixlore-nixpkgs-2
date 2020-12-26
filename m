From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aiomysql: unbreak build
Date: Sat, 26 Dec 2020 22:15:16 +0000
Message-ID: <107656.c751401499@nixpkgs.nixlore.dev>
In-Reply-To: <107656@nixpkgs.nixlore.dev>
References: <107656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107656#issuecomment-751401499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107656` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python39Packages.databases
- python39Packages.fastapi
- python39Packages.orm
- python39Packages.starlette

  3 packages failed to build:

- python37Packages.fastapi
- python38Packages.fastapi
- python38Packages.orm

  8 packages built:

- python37Packages.aiomysql
- python37Packages.databases
- python37Packages.orm
- python37Packages.starlette
- python38Packages.aiomysql
- python38Packages.databases
- python38Packages.starlette
- python39Packages.aiomysql
