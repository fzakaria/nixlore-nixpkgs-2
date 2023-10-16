From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*Binary: fix globbing
Date: Mon, 16 Oct 2023 06:35:44 +0000
Message-ID: <260410.c1763819246@nixpkgs.nixlore.dev>
In-Reply-To: <260410@nixpkgs.nixlore.dev>
References: <260410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260410#issuecomment-1763819246
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that we have hadrian bindists in the earlier binary GHCs, but none of the hadrian specific of the 9.2.4 one. A mystery to ponder some other time… Thanks!

Probably makes sense to merge this big rebuild the next iteration around.
