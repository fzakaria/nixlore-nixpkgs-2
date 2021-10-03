From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackaudio: 1.9.17 -> 1.9.19
Date: Sun, 03 Oct 2021 11:46:16 +0000
Message-ID: <136765.rc720815899@nixpkgs.nixlore.dev>
In-Reply-To: <136765.rc720747550@nixpkgs.nixlore.dev>
References: <136765@nixpkgs.nixlore.dev> <136765.rc720747550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136765#discussion_r720815899
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
> @@ -27,13 +27,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    name = "${prefix}jack2-${version}";

OK, done.
