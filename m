From: "HarryMakes" <HarryMakes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Fri, 26 Jun 2020 07:51:43 +0000
Message-ID: <91552.rc446025489@nixpkgs.nixlore.dev>
In-Reply-To: <91552.rc446015686@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev> <91552.rc446015686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r446025489
X-GitHub-Login: HarryMakes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itmdump/default.nix b/pkgs/development/tools/misc/itmdump/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig }:

Fixed.
