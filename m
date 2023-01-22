From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc924Binary: remove unnecessary hadrian workaround
Date: Sun, 22 Jan 2023 22:41:12 +0000
Message-ID: <212099.c1399628734@nixpkgs.nixlore.dev>
In-Reply-To: <212099@nixpkgs.nixlore.dev>
References: <212099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212099#issuecomment-1399628734
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random test whether or not a simple package will build correctly:

@ofborg build haskell.packages.ghc924Binary.pretty-simple
