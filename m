From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: add 8.8.4 (copied from 8.8.3)
Date: Sat, 18 Jul 2020 02:59:23 +0000
Message-ID: <93348.c660413494@nixpkgs.nixlore.dev>
In-Reply-To: <93348@nixpkgs.nixlore.dev>
References: <93348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93348#issuecomment-660413494
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ggreif Thanks for always sending these GHC updates.

I was able to build `haskell.compiler.ghc884`, as well as `haskell.packages.ghc884.lens` on my x86 NixOS system, so I think this should be good to be merged in.

Once you take it off `Draft`, ping me and I'll merge it in.

Also, would you be willing to backport this to the `release-20.03` branch?
