From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Wed, 23 Feb 2022 13:02:47 +0000
Message-ID: <160733.c1048759385@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1048759385
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got `stack` working in 05f768bc9e6, but I ended up having to pull it from the ghc8107 package set.

There are currently a few issues on the stack issue tracker about supporting GHC-9: https://github.com/commercialhaskell/stack/issues/5670.
