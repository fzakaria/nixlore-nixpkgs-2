From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shellFor: fix value of NIX_GHC_DOCDIR
Date: Thu, 16 Dec 2021 20:00:08 +0000
Message-ID: <150968.c996152453@nixpkgs.nixlore.dev>
In-Reply-To: <150968@nixpkgs.nixlore.dev>
References: <150968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150968#issuecomment-996152453
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is more important, now $NIX_GHC_DOCDIR/../.. contains
> > documentation with all dependenices, one subdirectory for dependency.
> 
> That’s nice. But is there any tooling that actually assumes this?

Not as far as I know, but it is nice that I can point my favorite file manager to it and get exactly matching documentation.
