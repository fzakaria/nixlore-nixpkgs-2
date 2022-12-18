From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 24.3 -> 25.1
Date: Sun, 18 Dec 2022 06:34:36 +0000
Message-ID: <205988.c1356694879@nixpkgs.nixlore.dev>
In-Reply-To: <205988@nixpkgs.nixlore.dev>
References: <205988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205988#issuecomment-1356694879
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should target staging branch instead of master, because cmake is a dependecy of a huge amount of packages.
> 
> I remember that there is a complicated set of git commands that should be made in order to fix this - rebasing via github interface generates a truckload of trash and the bots go crazy. For now, just ignore it.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
