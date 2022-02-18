From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.linux_4_4: drop
Date: Fri, 18 Feb 2022 17:21:36 +0000
Message-ID: <159237.c1044872473@nixpkgs.nixlore.dev>
In-Reply-To: <159237@nixpkgs.nixlore.dev>
References: <159237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159237#issuecomment-1044872473
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but that hasn't been a thing that people have been doing. Should I add the throw to pkgs/top-level/linux-kernels.nix, then?

Seems reasonable to me.

@jonringer btw, IIRC we backported removals of EOLed kernels to stable. I assume that's OK here as well?
