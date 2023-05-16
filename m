From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Tue, 16 May 2023 20:46:04 +0000
Message-ID: <158968.c1550337410@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1550337410
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I think this breaks [msteen's nix-prefetch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/nix-prefetch/default.nix?rgh-link-date=2023-05-16T20%3A28%3A44Z).
> > 
> > 
> > Aside: Last updated in 2021. Time to migrate to nurl.
> 
> I would happily migrate, if I could.

What prevents you? https://github.com/nix-community/nurl#supported-fetchers
