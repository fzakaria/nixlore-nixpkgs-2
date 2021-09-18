From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc on musl: Crude hack to allow integer-simple
Date: Sat, 18 Sep 2021 14:39:00 +0000
Message-ID: <138429.c922307544@nixpkgs.nixlore.dev>
In-Reply-To: <138429@nixpkgs.nixlore.dev>
References: <138429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138429#issuecomment-922307544
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsMusl.haskell.packages.integer-simple.ghc884.hello pkgsMusl.haskell.packages.integer-simple.ghc8107.hello
