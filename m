From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sun, 06 Aug 2023 13:39:27 +0000
Message-ID: <203093.c1666863717@nixpkgs.nixlore.dev>
In-Reply-To: <203093@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#issuecomment-1666863717
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MayNiklas it looks pretty decent. I don't see anything that doesn't fit the contributors guidelines, so if this is still something you want, I think it makes sense to have it polished up and ready for merging.

That sounds great!
I rebased against the master branch and made sure, the packages around it are sorted correctly.

I still think, this package makes sense in NixPkgs!
-> I use it to create PDF files (tables & invoices) with python scripts
-> since it depends on Latex, having everything locked by a flake.nix is great!
~~-> even if there are no current commits in the repository, it works great (once you get behind it)!~~ I just noticed there is development again!
