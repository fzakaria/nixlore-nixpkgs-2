From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sov: init as 0.71
Date: Wed, 25 May 2022 20:57:04 +0000
Message-ID: <174492.rc882109538@nixpkgs.nixlore.dev>
In-Reply-To: <174492.patch.87717cc8c571@nixpkgs.nixlore.dev>
References: <174492@nixpkgs.nixlore.dev> <174492.patch.87717cc8c571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174492#discussion_r882109538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub
> +, meson, pkg-config, wayland-scanner, ninja
> +, wayland, wayland-protocols, freetype,
> +...

```suggestion
```
