From: "danielgomez3" <danielgomez3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar "wlr/workspaces" module unknown
Date: Thu, 25 May 2023 08:02:37 +0000
Message-ID: <157101.c1562461060@nixpkgs.nixlore.dev>
In-Reply-To: <157101@nixpkgs.nixlore.dev>
References: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101#issuecomment-1562461060
X-GitHub-Login: danielgomez3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was

> > This issue is happening to me, despiting adding to both my home manager, and configuration.nix! (and done separately). I've tried everything so far in this thread.. I also generally have a lot of output error messages, although this isn't the hard part to debug:
> > ```
> >  $ waybar                                                                                                                  [15:26:28]
> > [2023-04-14 15:27:18.951] [warning] module wrl/workspaces: Unknown module: wrl/workspaces
> > ```
> 
> You made a typo, it's `wlr` not wrl.

That was definintely momentary. I'm still facing this issue! I have no workspaces! The overlay works for now, however.
