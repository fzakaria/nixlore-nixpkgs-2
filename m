From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] backport haskell.packages.ghc924.hiedb: dontCheck
Date: Wed, 31 Aug 2022 08:16:46 +0000
Message-ID: <189082.c1232615897@nixpkgs.nixlore.dev>
In-Reply-To: <189082@nixpkgs.nixlore.dev>
References: <189082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189082#issuecomment-1232615897
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport commits should be created using `cherry-pick -x`, so it's easier to find the original commit (see the [backporting guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes)). Can you please fix that and force-push to this branch?
