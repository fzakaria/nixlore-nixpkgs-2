From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eltclsh: init at 1.18
Date: Mon, 05 Sep 2022 08:03:00 +0000
Message-ID: <169941.rc962604496@nixpkgs.nixlore.dev>
In-Reply-To: <169941.patch.b1bba321458a@nixpkgs.nixlore.dev>
References: <169941@nixpkgs.nixlore.dev> <169941.patch.b1bba321458a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169941#discussion_r962604496
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/eltclsh/default.nix b/pkgs/development/tools/eltclsh/default.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
