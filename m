From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhs2tex: Add to top-level
Date: Thu, 12 May 2022 10:44:24 +0000
Message-ID: <169419.r970637999@nixpkgs.nixlore.dev>
In-Reply-To: <169419@nixpkgs.nixlore.dev>
References: <169419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169419#pullrequestreview-970637999
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add the new attribute to the list of top-level haskell packages in `pkgs/top-level/release-haskell.nix`, so we can keep tabs on it.

Would you also care to become maintainer for this package (by adding yourself to the list in `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml`)?
