From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add yex-lang language interpreter
Date: Sun, 16 Jan 2022 01:34:55 +0000
Message-ID: <154155.rc785379542@nixpkgs.nixlore.dev>
In-Reply-To: <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
References: <154155@nixpkgs.nixlore.dev> <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154155#discussion_r785379542
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13343,7 +13343,7 @@ with pkgs;
>  
>    acl2 = callPackage ../development/interpreters/acl2 { };
>    acl2-minimal = callPackage ../development/interpreters/acl2 { certifyBooks = false; };
> -
> +

Spurious whitespace in a spurious newline.
