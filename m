From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Tue, 25 Jun 2024 06:32:47 +0000
Message-ID: <212716.c2188088612@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-2188088612
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @CapSel.
What should be done to resolve this issue here?
Seems the problem wasn't reported to upstream https://github.com/haskus/packages/issues

* [GHC-15172](https://gitlab.haskell.org/ghc/ghc/-/issues/15172): Undecidable instances slip through
* [GHC #18806](https://gitlab.haskell.org/ghc/ghc/-/issues/18806): Linear types: multiplicity in pattern synonyms
