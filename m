From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.swarm: fix broken package
Date: Tue, 15 Nov 2022 21:47:48 +0000
Message-ID: <201344.c1315903995@nixpkgs.nixlore.dev>
In-Reply-To: <201344@nixpkgs.nixlore.dev>
References: <201344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201344#issuecomment-1315903995
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, sorry for pining everybody.  I tried to change the base branch from `master` to `haskell-updates`, but it looks like `master` was too far ahead of `haskell-updates`.

@natto1784 I'll go ahead and just cherry-pick these changes onto `haskell-updates`.  We generally ask Haskell-related PRs to be based on the `haskell-updates` branch.  Thanks for the PR!
