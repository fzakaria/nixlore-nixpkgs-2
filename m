From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.haskell.compiler.ghc8107Binary: Remove now-incorrect gmp dependency
Date: Mon, 20 Sep 2021 17:04:15 +0000
Message-ID: <138523.c923111412@nixpkgs.nixlore.dev>
In-Reply-To: <138523@nixpkgs.nixlore.dev>
References: <138523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138523#issuecomment-923111412
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe let's close this in favor of #138524 for simplicity's sake? Would like to get all changes in this rotation.

Sure, can do either.

I made this one separately because it is much easier, as it touches only musl; the other one touches all compilers.
