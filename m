From: "Salfurium" <Salfurium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar "wlr/workspaces" module unknown
Date: Wed, 19 Apr 2023 19:35:13 +0000
Message-ID: <157101.c1515272153@nixpkgs.nixlore.dev>
In-Reply-To: <157101@nixpkgs.nixlore.dev>
References: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101#issuecomment-1515272153
X-GitHub-Login: Salfurium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue is happening to me, despiting adding to both my home manager, and configuration.nix! (and done separately). I've tried everything so far in this thread.. I also generally have a lot of output error messages, although this isn't the hard part to debug:
> 
> ```
>  $ waybar                                                                                                                  [15:26:28]
> [2023-04-14 15:27:18.951] [warning] module wrl/workspaces: Unknown module: wrl/workspaces
> ```

You made a typo, it's `wlr` not wrl.
