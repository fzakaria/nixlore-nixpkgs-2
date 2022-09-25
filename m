From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Sun, 25 Sep 2022 20:15:25 +0000
Message-ID: <192273.c1257270831@nixpkgs.nixlore.dev>
In-Reply-To: <192273@nixpkgs.nixlore.dev>
References: <192273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192273#issuecomment-1257270831
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you pull `haskell-updates` again and build `ghc-9.5.20220921` which I'm interested in – it has to use the new hadrian build system. So far cross has regressed and `x86_64-darwin` native.

`ghc-9.5.20220921` built successfully at mainline 84e79cfbfcefbf90e71ed8921fb424d5cfc5211b (i.e. right after this merged) on powerpc64le-linux.
