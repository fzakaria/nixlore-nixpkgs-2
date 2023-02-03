From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix shell does not provide Alex, Happy to Cabal-Install
Date: Fri, 03 Feb 2023 16:34:28 +0000
Message-ID: <176887.c1416112836@nixpkgs.nixlore.dev>
In-Reply-To: <176887@nixpkgs.nixlore.dev>
References: <176887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176887#issuecomment-1416112836
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems unfortunate that cabal-install doesn't know to take build-tools from Nix, although I guess it makes sense that it wouldn't know this.

@cdepillabout There's an upstream issue for it and the maintainers are open to PR's adding support:

https://github.com/haskell/cabal/issues/8434#issuecomment-1246998662
