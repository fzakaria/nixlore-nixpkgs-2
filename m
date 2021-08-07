From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] fragments: init at 2.0-unstable
Date: Sat, 07 Aug 2021 10:52:24 +0000
Message-ID: <132819.rc684618238@nixpkgs.nixlore.dev>
In-Reply-To: <132819.rc684033055@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev> <132819.rc684033055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819#discussion_r684618238
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    autoconf
> +    automake
> +    cmake
> +    desktop-file-utils
> +    libtool
> +    meson
> +    ninja
> +    pkgconfig

Good point, I'll check this after I get this to compile properly :)
