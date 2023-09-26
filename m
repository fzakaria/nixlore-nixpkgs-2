From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Tue, 26 Sep 2023 23:33:42 +0000
Message-ID: <247256.rc1337876755@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1337876755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -4,6 +4,37 @@ with lib;
> [...]
> +    "km-00000816.ini"
> +    "km-0000100c.ini"
> +    "km-00010409.ini"
> +    "km-19360409.ini"
> +    "sesman.ini"
> +    "startwm.sh"
> +    "xrdp.ini"
> +    "xrdp_keyboard.ini"

From where did you get that list?
