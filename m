From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam-runtime: 0.20210630.0 -> 0.20210906.1
Date: Wed, 06 Oct 2021 07:41:40 +0000
Message-ID: <140711.rc722968303@nixpkgs.nixlore.dev>
In-Reply-To: <140711.patch.7e5136fcc483@nixpkgs.nixlore.dev>
References: <140711@nixpkgs.nixlore.dev> <140711.patch.7e5136fcc483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140711#discussion_r722968303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/runtime.nix b/pkgs/games/steam/runtime.nix
> @@ -7,12 +7,12 @@
>  stdenv.mkDerivation rec {
>  
>    pname = "steam-runtime";

```suggestion
stdenv.mkDerivation rec {
  pname = "steam-runtime";
```
