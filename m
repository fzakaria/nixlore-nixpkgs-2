From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Wed, 30 Nov 2022 02:27:41 +0000
Message-ID: <193920.rc1035467793@nixpkgs.nixlore.dev>
In-Reply-To: <193920.rc1013501584@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.rc1013501584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r1035467793
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +      Mod Management, Game Customizing, Auto Installing (Forge,
> +      Fabric, Quilt, LiteLoader and OptiFine), Modpack Creating,
> +      UI Customization, and more.
> +    '';
> +    license = licenses.gpl3Plus;
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    maintainers = with maintainers; [ yisuidenghua ];
> +    platforms = platforms.all;

Done.
