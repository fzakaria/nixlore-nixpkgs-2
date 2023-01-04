From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbl: fix aarch64-darwin build
Date: Wed, 04 Jan 2023 10:53:13 +0000
Message-ID: <175093.c1370772125@nixpkgs.nixlore.dev>
In-Reply-To: <175093@nixpkgs.nixlore.dev>
References: <175093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175093#issuecomment-1370772125
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this should be rebased to remove
> 
> https://github.com/NixOS/nixpkgs/blob/9833d56c2483c3635339b1636dee61b52e3378fc/pkgs/tools/archivers/gbl/default.nix#L50-L51

Well-spotted, updated!

> Also, s/dac-gmbh/jonas-schievink/g.

Thanks! Unfortunate that that archive is _also_ archived already, but indeed I didn't find a more recent fork.
