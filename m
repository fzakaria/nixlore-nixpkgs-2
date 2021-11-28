From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: 0.39.2 -> 0.40.0
Date: Sun, 28 Nov 2021 08:13:44 +0000
Message-ID: <147657.rc757859291@nixpkgs.nixlore.dev>
In-Reply-To: <147657.patch.14e055c45468@nixpkgs.nixlore.dev>
References: <147657@nixpkgs.nixlore.dev> <147657.patch.14e055c45468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147657#discussion_r757859291
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wtf/default.nix b/pkgs/applications/misc/wtf/default.nix
> @@ -3,21 +3,20 @@
>  , lib
>  , makeWrapper
>  , ncurses
> -, stdenv

still needed for meta.broken
