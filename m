From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdparanoia fails to cross-build
Date: Tue, 05 Jul 2022 19:26:02 +0000
Message-ID: <180188.c1175417749@nixpkgs.nixlore.dev>
In-Reply-To: <180188@nixpkgs.nixlore.dev>
References: <180188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180188#issuecomment-1175417749
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but it seems you're using a haskell.nix which may be using an outdated nixpkgs revision. I'd be more convinced this is still an issue if you could reproduce on nixpkgs master.
