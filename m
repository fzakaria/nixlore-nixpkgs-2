From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Tue, 25 Oct 2022 06:07:19 +0000
Message-ID: <193920.rc1004041457@nixpkgs.nixlore.dev>
In-Reply-To: <193920.rc993156859@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.rc993156859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r1004041457
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    icon = "hmcl";
> +    comment = "A Minecraft Launcher which is multi-functional, cross-platform and popular";
> +    desktopName = "HMCL (bin)";
> +    categories = [ "Game" ];
> +  });
> +
> +
> +  meta = with lib; {

Added, thanks.
