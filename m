From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Tue, 13 Oct 2020 02:06:46 +0000
Message-ID: <100199.c707439230@nixpkgs.nixlore.dev>
In-Reply-To: <100199@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#issuecomment-707439230
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do i understand it correctly that the behavior should be like
> > ```
> > 1. download GNOME ISO
> > 
> > 2. just install
> > 
> > 3. have GNOME desktop installed
> > ```
> > 
> > 
> > that sounds very intuitive
> 
> Precisely. The most basic user should have an aligned configuration for the image they have chosen to use

Though I will add that "2. just install" probably won't be a reality because they still have to configure a user manually.
