From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-catwalk: init at 0.4.0
Date: Thu, 27 Jul 2023 02:57:38 +0000
Message-ID: <245476.rc1275678707@nixpkgs.nixlore.dev>
In-Reply-To: <245476@nixpkgs.nixlore.dev>
References: <245476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245476#discussion_r1275678707
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1721,6 +1721,8 @@ self: super: with self; {
>  
>    catppuccin = callPackage ../development/python-modules/catppuccin { };
>  
> +  catppuccin-catwalk = callPackage ../development/python-modules/catppuccin-catwalk { };
> +

```suggestion
```
