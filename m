From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamehub: init at 0.16.3-2
Date: Mon, 25 Apr 2022 15:27:05 +0000
Message-ID: <158044.rc857756181@nixpkgs.nixlore.dev>
In-Reply-To: <158044.patch.e4c6c49cf740@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev> <158044.patch.e4c6c49cf740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044#discussion_r857756181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    sqlite
> +    webkitgtk
> +  ];
> +
> +  meta = with lib; {
> +    description = "All your games in one place";
> +    homepage = "https://tkashkin.github.io/projects/gamehub";
> +    description = "All your games in one place";

```suggestion
```
