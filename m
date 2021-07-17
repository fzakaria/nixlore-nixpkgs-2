From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-code: 3.4.1 -> 6.0.0
Date: Sat, 17 Jul 2021 00:49:17 +0000
Message-ID: <130332.rc671582910@nixpkgs.nixlore.dev>
In-Reply-To: <130332.rc671432143@nixpkgs.nixlore.dev>
References: <130332@nixpkgs.nixlore.dev> <130332.rc671432143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130332#discussion_r671582910
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-code/default.nix b/pkgs/desktops/pantheon/apps/elementary-code/default.nix
> @@ -71,12 +64,14 @@ stdenv.mkDerivation rec {
> [...]
> +    gtksourceview4
>      gtkspell3
>      libgee
>      libgit2-glib
> +    libhandy
>      libpeas
>      libsoup
> +    polkit

Done.
