From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] haskellPackages: update stackage and hackage
Date: Wed, 05 Oct 2022 22:20:40 +0000
Message-ID: <194600.c1269045271@nixpkgs.nixlore.dev>
In-Reply-To: <194600@nixpkgs.nixlore.dev>
References: <194600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194600#issuecomment-1269045271
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, I encountered a bug while builiding ghc-check for 9.4 (on route to ghcide) and have reported it upstream.
I think it’s an upstream bug, but if any of you know if this could be our fault, that would be good to know.
https://gitlab.haskell.org/ghc/ghc/-/issues/22260
