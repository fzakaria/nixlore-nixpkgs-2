From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppreference-doc: init at 2022.07.30
Date: Sun, 04 Sep 2022 08:53:16 +0000
Message-ID: <188549.rc962276668@nixpkgs.nixlore.dev>
In-Reply-To: <188549.patch.db48e5175ffd@nixpkgs.nixlore.dev>
References: <188549@nixpkgs.nixlore.dev> <188549.patch.db48e5175ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188549#discussion_r962276668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/cppreference-doc/default.nix b/pkgs/development/misc/cppreference-doc/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenvNoCC, fetchurl }:

```suggestion
{ lib, stdenvNoCC, fetchurl }:

```
