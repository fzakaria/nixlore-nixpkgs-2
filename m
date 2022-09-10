From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enyo-launcher: 2.0.2 -> 2.0.5, renamed from enyo-doom
Date: Sat, 10 Sep 2022 00:22:12 +0000
Message-ID: <188557.rc967550461@nixpkgs.nixlore.dev>
In-Reply-To: <188557.patch.f0de0cf811e0@nixpkgs.nixlore.dev>
References: <188557@nixpkgs.nixlore.dev> <188557.patch.f0de0cf811e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188557#discussion_r967550461
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/enyo-launcher/default.nix b/pkgs/games/enyo-launcher/default.nix
> @@ -1,25 +1,25 @@
> [...]
>    meta = {
> -    homepage = "https://gitlab.com/sdcofer70/enyo-doom";
> +    homepage = "https://gitlab.com/sdcofer70/enyo-launcher";
>      description = "Frontend for Doom engines";
>      license = lib.licenses.gpl3Plus;
>      platforms = lib.platforms.unix;
> -    maintainers = [ lib.maintainers.tadfisher ];
> +    maintainers = [ lib.maintainers.usrfriendly ];

I approve of this, FWIW.
