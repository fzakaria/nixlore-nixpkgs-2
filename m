From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvips: fix on darwin-aarch64 by providing pkg-config
Date: Sun, 15 May 2022 12:46:47 +0000
Message-ID: <173054.c1126932366@nixpkgs.nixlore.dev>
In-Reply-To: <173054@nixpkgs.nixlore.dev>
References: <173054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173054#issuecomment-1126932366
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Doesn't pkgconfig propagate pkg-config?
> 
> You'd think, wouldn't you?

https://github.com/NixOS/nixpkgs/blob/acdec6d29872fafa56629f6316ebf873657b65bc/pkgs/development/python-modules/pkgconfig/default.nix#L43
