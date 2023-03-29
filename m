From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Wed, 29 Mar 2023 10:02:40 +0000
Message-ID: <206983.rc1151695571@nixpkgs.nixlore.dev>
In-Reply-To: <206983.patch.03497d4ab4c6@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev> <206983.patch.03497d4ab4c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#discussion_r1151695571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/3.3.nix b/pkgs/servers/web-apps/netbox/3.3.nix
> @@ -0,0 +1,114 @@
> +{ lib

Please don't duplicate the entire file
