From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.6 -> 2.0.0
Date: Thu, 14 Sep 2023 14:43:42 +0000
Message-ID: <255061.c1719595920@nixpkgs.nixlore.dev>
In-Reply-To: <255061@nixpkgs.nixlore.dev>
References: <255061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255061#issuecomment-1719595920
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 255061` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.shap
- python310Packages.shap.dist

  8 packages built:

- haskellPackages.xgboost-haskell
- haskellPackages.xgboost-haskell.doc
- python310Packages.xgboost
- python310Packages.xgboost.dist
- python311Packages.xgboost
- python311Packages.xgboost.dist
- xgboost
- xgboostWithCuda
