From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.0 -> 1.38.1
Date: Sat, 19 Mar 2022 00:55:00 +0000
Message-ID: <164761.rc830418639@nixpkgs.nixlore.dev>
In-Reply-To: <164761.patch.8cc8898f33cb@nixpkgs.nixlore.dev>
References: <164761@nixpkgs.nixlore.dev> <164761.patch.8cc8898f33cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164761#discussion_r830418639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -62,36 +62,25 @@ let
> [...]
> -     "sdk": {
> --        "version": "6.0.100"
> -+        "version": "6.0"
> -     }
> - }
> -'';
> -
>  in stdenv.mkDerivation rec {

```suggestion
```
