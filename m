From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{6,8}: work around output cycles on aarch64-darwin
Date: Tue, 31 Oct 2023 04:21:57 +0000
Message-ID: <258280.c1786419839@nixpkgs.nixlore.dev>
In-Reply-To: <258280@nixpkgs.nixlore.dev>
References: <258280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258280#issuecomment-1786419839
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like `ormolu` is not failing anymore on the M1 runner. The build has now run [into a different issue](https://gitlab.haskell.org/ghc/ghc/-/issues/24041) which is unrelated to this change.

Hey, sorry I hadn't gotten back to you.

Is this PR still stuck on waiting for https://gitlab.haskell.org/ghc/ghc/-/issues/24041 to be fixed?
