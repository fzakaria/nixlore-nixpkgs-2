From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tpm2-pytss
Date: Wed, 30 Aug 2023 03:30:18 +0000
Message-ID: <252023.c1698433543@nixpkgs.nixlore.dev>
In-Reply-To: <252023@nixpkgs.nixlore.dev>
References: <252023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252023#issuecomment-1698433543
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a patch for it yet, but adding -D_FORTIFY_SOURCE=0 to this list gets it to build.
> 
> https://github.com/baloo/tpm2-pytss/blob/89a24a0e2f02b51cb989e17df0b3229576730778/setup.py#L187

[deleted] ~~Tried to make a patch file https://github.com/Cryolitia/tpm2-pytss/compare/9f27d0c0bdd42574b158c0372213e259fad80798..8a51a09fe998f147149ef77aed63ff6942ba929c.patch , but still not works for me~~
