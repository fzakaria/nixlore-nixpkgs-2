From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.base58: avoid dependency on pytest-benchmark
Date: Sun, 14 May 2023 18:31:46 +0000
Message-ID: <231258.c1546970527@nixpkgs.nixlore.dev>
In-Reply-To: <231258@nixpkgs.nixlore.dev>
References: <231258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231258#issuecomment-1546970527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 packages failed to build and are new build failures:
> 
>     * python310Packages.strawberry-graphql: [plain log](https://termbin.com/218a)
> 
>     * python310Packages.strawberry-graphql.dist: [plain log](https://termbin.com/jzjm)
> 
>     * python311Packages.strawberry-graphql: [plain log](https://termbin.com/tbis)
> 
>     * python311Packages.strawberry-graphql.dist: [plain log](https://termbin.com/94mp9)

flaky and manually verified that they build
