From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 5.0.0 -> 5.2.0
Date: Mon, 21 Aug 2023 14:42:36 +0000
Message-ID: <249148.c1686466248@nixpkgs.nixlore.dev>
In-Reply-To: <249148@nixpkgs.nixlore.dev>
References: <249148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249148#issuecomment-1686466248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you previously said that we should eventually move this out of `nodePackages`

Better sooner than later because it makes literally everything easier.

> where would it be better to move it instead?

Somewhere fitting like any other package under pkgs.

> Is there any example I could take a look at?

Take a look at the other packages which migrated out of nodePackages.
