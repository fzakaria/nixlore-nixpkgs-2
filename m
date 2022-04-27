From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alps: 2021-09-29 -> 2022-03-01
Date: Wed, 27 Apr 2022 15:11:40 +0000
Message-ID: <170503.rc859922967@nixpkgs.nixlore.dev>
In-Reply-To: <170503.patch.dc75a521b8a4@nixpkgs.nixlore.dev>
References: <170503@nixpkgs.nixlore.dev> <170503.patch.dc75a521b8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170503#discussion_r859922967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildGoModule rec {
>    pname = "alps";
> -  version = "2021-09-29";
> +  version = "2021-03-01";

```suggestion
  version = "2022-03-01";
```
