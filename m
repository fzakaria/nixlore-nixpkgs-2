From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.3.1 -> 3.4.0
Date: Wed, 16 Mar 2022 00:13:01 +0000
Message-ID: <163968.rc827514362@nixpkgs.nixlore.dev>
In-Reply-To: <163968.patch.50bc5c0f8ff6@nixpkgs.nixlore.dev>
References: <163968@nixpkgs.nixlore.dev> <163968.patch.50bc5c0f8ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163968#discussion_r827514362
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -144,11 +144,9 @@ let
>        # --version`), as well as the local documentation for all builtins (and
>        # maybe other things).
>        url = "https://github.com/fish-shell/fish-shell/releases/download/${version}/${pname}-${version}.tar.xz";
> -      sha256 = "sha256-tbTuGlJpdiy76ZOkvWUH5nXkEAzpu+hCFKXusrGfrok=";
> +      sha256 = "sha256-tbSKuEhrGe9xajL39GuIuepTVhVfDpZ+6Z9Ak2RUE8U=";

Interesting how the hashes start with the same two characters :smile:
