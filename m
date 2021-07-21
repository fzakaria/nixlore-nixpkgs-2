From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: cabal unable to find alex and happy in a shell produced with `shellFor`
Date: Wed, 21 Jul 2021 18:27:02 +0000
Message-ID: <130556.c884399842@nixpkgs.nixlore.dev>
In-Reply-To: <130556@nixpkgs.nixlore.dev>
References: <130556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130556#issuecomment-884399842
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah there some some issue about this before. There isn't a good way to get it in the package database. And for thing like is just an exe it doesn't make much since. It would be nicer if there was some other way to tell cabal "trust me, I'm the right version".
