From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: Add session file
Date: Sun, 15 May 2022 16:44:45 +0000
Message-ID: <173159.rc873195018@nixpkgs.nixlore.dev>
In-Reply-To: <173159.patch.ec200f9624da@nixpkgs.nixlore.dev>
References: <173159@nixpkgs.nixlore.dev> <173159.patch.ec200f9624da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173159#discussion_r873195018
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -60,6 +62,8 @@ stdenv.mkDerivation rec {
>      See https://github.com/riverwm/river/blob/7ffa2f4b9e7abf7d152134f555373c2b63ccfc1d/river/main.zig#L56
>    */
>    installFlags = [ "DESTDIR=$(out)" ];
> +

```suggestion
 
```
