From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.7.0 -> 1.7.8
Date: Wed, 27 Oct 2021 19:06:48 +0000
Message-ID: <143176.rc737765674@nixpkgs.nixlore.dev>
In-Reply-To: <143176.patch.671670133fe4@nixpkgs.nixlore.dev>
References: <143176@nixpkgs.nixlore.dev> <143176.patch.671670133fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143176#discussion_r737765674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -1,16 +1,16 @@
> [...]
>  stdenv.mkDerivation rec {
> -  version = "1.7.0";
> +  version = "1.7.8";
>    pname = "tdlib";
>  
>    src = fetchFromGitHub {
>      owner = "tdlib";
>      repo = "td";

```suggestion
    repo = "td";
```
