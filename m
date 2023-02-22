From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.3 -> 1.7.4
Date: Wed, 22 Feb 2023 01:45:40 +0000
Message-ID: <216795.c1439320797@nixpkgs.nixlore.dev>
In-Reply-To: <216795@nixpkgs.nixlore.dev>
References: <216795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216795#issuecomment-1439320797
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216795` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.optuna
- xgboostWithCuda

  4 packages built:

- haskellPackages.xgboost-haskell
- python310Packages.xgboost
- python311Packages.xgboost
- xgboost
