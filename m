From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 05 Aug 2023 11:00:46 +0000
Message-ID: <119132.rc1285021519@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc1284639934@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc1284639934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r1285021519
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1249,6 +1249,15 @@
> [...]
> +  ./services/web-apps/pict-rs.nix
> +  ./services/web-apps/peertube.nix
> +  ./services/web-apps/plantuml-server.nix
> +  ./services/web-apps/plausible.nix
> +  ./services/web-apps/pgpkeyserver-lite.nix
> +  ./services/web-apps/powerdns-admin.nix
> +  ./services/web-apps/prosody-filer.nix
> +  ./services/web-apps/matomo.nix

Oops, looks like the rebase went wrong. I'll fix this
