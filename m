From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-doc: init at 0.3.3
Date: Wed, 12 Aug 2020 21:23:47 +0000
Message-ID: <95161.rc469555135@nixpkgs.nixlore.dev>
In-Reply-To: <95161.rc469164372@nixpkgs.nixlore.dev>
References: <95161@nixpkgs.nixlore.dev> <95161.rc469164372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95161#discussion_r469555135
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, rustPlatform, fetchFromGitHub, boost, nix, pkg-config, ... }:

Changed.
