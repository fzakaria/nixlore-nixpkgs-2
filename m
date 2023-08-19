From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.aiomysql: fix build dependency constraints
Date: Sat, 19 Aug 2023 18:00:26 +0000
Message-ID: <250206.c1685075691@nixpkgs.nixlore.dev>
In-Reply-To: <250206@nixpkgs.nixlore.dev>
References: <250206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250206#issuecomment-1685075691
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250206` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python310Packages.orm
- python310Packages.orm.dist
- python310Packages.ormar
- python310Packages.ormar.dist
- python311Packages.orm
- python311Packages.orm.dist
- python311Packages.ormar
- python311Packages.ormar.dist

  4 packages built:

- python310Packages.aiomysql
- python310Packages.aiomysql.dist
- python311Packages.aiomysql
- python311Packages.aiomysql.dist
