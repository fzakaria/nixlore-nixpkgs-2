From: "iteratee" <iteratee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc924: backport Cabal bugfix
Date: Mon, 07 Nov 2022 21:45:30 +0000
Message-ID: <200063.c1306241589@nixpkgs.nixlore.dev>
In-Reply-To: <200063@nixpkgs.nixlore.dev>
References: <200063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200063#issuecomment-1306241589
X-GitHub-Login: iteratee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. I got the patch applying via fetchpatch. It's building now, and I'll push the change up when I can test the resulting ghc.

Verified that I'm using the `fetchpatch` version and everything is building smoothly. Hopefully it's easier to review now.
