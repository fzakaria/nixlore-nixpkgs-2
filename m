From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpoly: 0.1.8 -> 0.1.9
Date: Sun, 09 May 2021 01:33:51 +0000
Message-ID: <121177.r655033080@nixpkgs.nixlore.dev>
In-Reply-To: <121177@nixpkgs.nixlore.dev>
References: <121177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121177#pullrequestreview-655033080
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/121177

1 package failed to build:
tamarin-prover

17 packages built:
bluespec glasgow haskellPackages.linearEqSolver haskellPackages.sbv libpoly maude python38Packages.manticore python38Packages.nmigen python38Packages.nmigen-boards python38Packages.nmigen-soc python39Packages.glasgow python39Packages.manticore python39Packages.nmigen python39Packages.nmigen-boards python39Packages.nmigen-soc yices yosys-bluespec
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
