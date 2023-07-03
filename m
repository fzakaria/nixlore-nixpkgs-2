From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.httpx: 0.23.3 -> 0.24.1
Date: Mon, 03 Jul 2023 11:17:09 +0000
Message-ID: <237274.c1617984655@nixpkgs.nixlore.dev>
In-Reply-To: <237274@nixpkgs.nixlore.dev>
References: <237274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237274#issuecomment-1617984655
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased away the changes that have already been merged.  I think the rest is now good for review?

```
dropping b1aeda150799209be82285f9fdf86d291200abbf python310Packages.pytest-httpx: 0.21.3 -> 0.22.0 -- patch contents already upstream
dropping 7a81cb6803390d183924df84f420eded64288ea5 python310Packages.frogmouth: relax dependency on httpx -- patch contents already upstream
```
