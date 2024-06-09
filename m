From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Sun, 09 Jun 2024 18:49:07 +0000
Message-ID: <171136.c2156735908@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-2156735908
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I blindly copied @arbv pam config and surprised how well it works.
> 
> I also have this module to turn off fprintd when laptop lid is closed and docked to a monitor.
> https://github.com/fzakaria/nix-home/blob/framework-laptop/modules/nixos/fprint-laptop-lid.nix
> 
> I was tired of sudo asking for fingerprint permissions.
> 
> @arbv is there a more "correct" way to do that?

I have no idea, TBH. What I did is recreated the configuration from arch while I still had it on my machine.
