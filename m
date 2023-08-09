From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.monad-bayes: Jailbreak and override
Date: Wed, 09 Aug 2023 09:55:05 +0000
Message-ID: <248112.c1671022099@nixpkgs.nixlore.dev>
In-Reply-To: <248112@nixpkgs.nixlore.dev>
References: <248112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248112#issuecomment-1671022099
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with `nix build .#haskell.packages.ghc945.monad-bayes` since 9.4.6 is not yet on the cache.
