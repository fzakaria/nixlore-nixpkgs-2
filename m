From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Wed, 19 Jul 2023 16:58:23 +0000
Message-ID: <243242.rc1268366014@nixpkgs.nixlore.dev>
In-Reply-To: <243242.rc1268359870@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.rc1268359870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1268366014
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch b/pkgs/os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch
> @@ -1,18 +1,20 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
> -From: Eelco Dolstra <eelco.dolstra@logicblox.com>
> -Date: Fri, 12 Apr 2013 13:16:57 +0200
> +From 400dfb2405f42da99c37a9a5c00edd2dd56e7cc1 Mon Sep 17 00:00:00 2001

Let me know if this is not enough. It's a bit annoying to go ahead and change all the patches manually to the original author because I was using git to reflow everything.
