From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Sat, 26 Aug 2023 08:32:14 +0000
Message-ID: <251383.c1694227891@nixpkgs.nixlore.dev>
In-Reply-To: <251383@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#issuecomment-1694227891
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> - homepage = "https://github.com/ethereum/web3";
> + homepage = "https://github.com/ethereum/web3.py";
> ```
> 
> The homepage seems to be dead.

Good catch, updated both home page and description.
