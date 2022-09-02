From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: cabal unable to find alex and happy in a shell produced with `shellFor`
Date: Fri, 02 Sep 2022 04:44:09 +0000
Message-ID: <130556.c1235061102@nixpkgs.nixlore.dev>
In-Reply-To: <130556@nixpkgs.nixlore.dev>
References: <130556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130556#issuecomment-1235061102
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why shouldn't an executable go into the package db? It seems as though the v2 cabal workflows expect them to be there?

See this related issue: https://github.com/haskell/cabal/issues/8434
