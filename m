From: "l-epple" <l-epple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates]: haskell.packages.ghc924.servant-*: fix with lens 5.2
Date: Fri, 02 Sep 2022 13:26:15 +0000
Message-ID: <189437.c1235504896@nixpkgs.nixlore.dev>
In-Reply-To: <189437@nixpkgs.nixlore.dev>
References: <189437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189437#issuecomment-1235504896
X-GitHub-Login: l-epple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR `nix-build maintainers/scripts/haskell/test-configurations.nix --argstr files configuration-ghc-9.2.x.nix` also succeeds again, at least on `x86_64-linux`.
