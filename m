From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.0 -> 2.0.1
Date: Wed, 25 Oct 2023 05:53:10 +0000
Message-ID: <260985.c1778560909@nixpkgs.nixlore.dev>
In-Reply-To: <260985@nixpkgs.nixlore.dev>
References: <260985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260985#issuecomment-1778560909
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260985` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.shap
- python310Packages.shap.dist
- python311Packages.shap
- python311Packages.shap.dist

  5 packages built:

- python310Packages.xgboost
- python310Packages.xgboost.dist
- python311Packages.xgboost
- python311Packages.xgboost.dist
- xgboost
