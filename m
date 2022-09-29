From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Thu, 29 Sep 2022 10:08:29 +0000
Message-ID: <193493.rc983342049@nixpkgs.nixlore.dev>
In-Reply-To: <193493.rc983334461@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev> <193493.rc983334461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493#discussion_r983342049
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
> @@ -229,7 +229,12 @@ stdenv.mkDerivation rec {
>    '';

Done
