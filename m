From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rye: unstable-2023-04-23 -> 0.6.0
Date: Mon, 05 Jun 2023 13:14:56 +0000
Message-ID: <235615.rc1218058606@nixpkgs.nixlore.dev>
In-Reply-To: <235615.patch.c46274cf4516@nixpkgs.nixlore.dev>
References: <235615@nixpkgs.nixlore.dev> <235615.patch.c46274cf4516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235615#discussion_r1218058606
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -1,6 +1,8 @@
>  { lib
>  , fetchFromGitHub
>  , rustPlatform
> +, bashInteractive

```suggestion
```
