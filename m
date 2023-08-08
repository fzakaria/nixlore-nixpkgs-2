From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-nightly (darwin)
Date: Tue, 08 Aug 2023 07:10:01 +0000
Message-ID: <229275.c1669032526@nixpkgs.nixlore.dev>
In-Reply-To: <229275@nixpkgs.nixlore.dev>
References: <229275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229275#issuecomment-1669032526
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roberto (the `lpeg` maintainer) never got back to me.

Since I'm not a MacOS user, I won't be putting any more effort into this.

I suggest you [reach out to him](https://www.inf.puc-rio.br/~roberto/) and send him a patch based on @nifoc's workaround.

If it doesn't get accepted, you could create a `liblpeg` package in `nixpkgs`.
