From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-compiler: init at 0.9
Date: Sun, 05 Dec 2021 23:21:24 +0000
Message-ID: <148774.rc762631612@nixpkgs.nixlore.dev>
In-Reply-To: <148774.r823447061@nixpkgs.nixlore.dev>
References: <148774@nixpkgs.nixlore.dev> <148774.r823447061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148774#discussion_r762631612
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kaitai_struct/default.nix b/pkgs/development/compilers/kaitai_struct/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, sbt-with-scala-native

Not used?
