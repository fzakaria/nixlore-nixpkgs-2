From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.10.1 -> 6.11.0, signal-desktop-beta: 6.11.0-beta.2 -> 6.12.0-beta.1
Date: Fri, 07 Apr 2023 11:16:54 +0000
Message-ID: <222980.rc1160634845@nixpkgs.nixlore.dev>
In-Reply-To: <222980.patch.f14564a4d47a@nixpkgs.nixlore.dev>
References: <222980@nixpkgs.nixlore.dev> <222980.patch.f14564a4d47a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222980#discussion_r1160634845
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,12 +1,12 @@
> [...]
> +    hash = "sha256-nhUrxwcE53QG2akSHCFKJR62ydwZ7d4LI+l4o1bgKJo=";
>    };
>    signal-desktop-beta = {
>      dir = "Signal Beta";
> -    version = "6.11.0-beta.2";
> -    hash = "sha256-tw8VsPC0shKIN13ICD0PVKhKxA7rdj16r2lP2UEJGsY=";
> +    version = "6.13.0-beta.1";
> +    hash = "sha256-An76VcyuDvTVgXL8sVx0El5EognReiiUBTbRxNmMOrQ=";

```suggestion
    version = "6.14.0-beta.1";
    hash = "sha256-17yMRCuWcg/H+HdTg+x24FGryMftE2iYpJCR5Waauwc=";
```
