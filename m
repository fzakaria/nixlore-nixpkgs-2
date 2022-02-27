From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.linux_4_4: drop
Date: Sun, 27 Feb 2022 23:53:26 +0000
Message-ID: <159237.c1053728280@nixpkgs.nixlore.dev>
In-Reply-To: <159237@nixpkgs.nixlore.dev>
References: <159237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159237#issuecomment-1053728280
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sure, but that hasn't been a thing that people have been doing. Should I add the throw to pkgs/top-level/linux-kernels.nix, then?
> 
> Seems reasonable to me.
> 
> @jonringer btw, IIRC we backported removals of EOLed kernels to stable. I assume that's OK here as well?

That's fine with me. cc @NixOS/nixos-release-managers
