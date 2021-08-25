From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nhentai: init -> 0.4.16
Date: Wed, 25 Aug 2021 23:24:18 +0000
Message-ID: <135489.rc696178251@nixpkgs.nixlore.dev>
In-Reply-To: <135489.r738908104@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev> <135489.r738908104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489#discussion_r696178251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, pythonPackages }:

```suggestion
{ lib, python3Packages }:

```
