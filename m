From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Mon, 06 Sep 2021 09:04:56 +0000
Message-ID: <136453.rc702734133@nixpkgs.nixlore.dev>
In-Reply-To: <136453.rc702586236@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev> <136453.rc702586236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#discussion_r702734133
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -109,6 +109,7 @@ stdenv.mkDerivation rec {
>        such as InDesign.
>      '';
>      homepage = "https://sile-typesetter.org";
> +    changelog = "https://github.com/sile-typesetter/sile/raw/v${version}/CHANGELOG.md";

Sure, done.
