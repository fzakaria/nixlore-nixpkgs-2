From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.2.1 -> 2.3
Date: Mon, 01 Mar 2021 09:57:12 +0000
Message-ID: <114717.rc584578776@nixpkgs.nixlore.dev>
In-Reply-To: <114717.patch.70ef3914bc72@nixpkgs.nixlore.dev>
References: <114717@nixpkgs.nixlore.dev> <114717.patch.70ef3914bc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114717#discussion_r584578776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
> @@ -52,6 +74,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +   homepage    = "https://luakit.github.io/";

```suggestion
    homepage = "https://luakit.github.io/";
```
