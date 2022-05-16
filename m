From: "eddsteel" <eddsteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport 27.2-8.3 -> 28.1-9.0
Date: Mon, 16 May 2022 22:20:28 +0000
Message-ID: <173317.rc874204979@nixpkgs.nixlore.dev>
In-Reply-To: <173317.patch.05871e382dcc@nixpkgs.nixlore.dev>
References: <173317@nixpkgs.nixlore.dev> <173317.patch.05871e382dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173317#discussion_r874204979
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
> @@ -114,7 +113,7 @@ stdenv.mkDerivation rec {
>        extensions are distributed with GNU Emacs; others are available
>        separately.
>  
> -      This is the "Mac port" addition to GNU Emacs 26. This provides a native
> +      This is the "Mac port" addition to GNU Emacs. This provides a native

This was confusing to me, since it's not currently anything to do with Emacs 26.
