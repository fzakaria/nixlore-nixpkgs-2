From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc94.X11-xft: extract cabal#8455 workaround into helper function
Date: Sat, 04 Feb 2023 11:09:47 +0000
Message-ID: <214446.c1416724406@nixpkgs.nixlore.dev>
In-Reply-To: <214446@nixpkgs.nixlore.dev>
References: <214446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214446#issuecomment-1416724406
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build haskell.packages.ghc94.X11-xft haskell.packages.ghc94.pango haskell.packages.ghc94.cairo haskell.packages.ghc94.glib
