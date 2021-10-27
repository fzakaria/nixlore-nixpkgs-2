From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arcan updates
Date: Wed, 27 Oct 2021 00:24:14 +0000
Message-ID: <143042.rc737015312@nixpkgs.nixlore.dev>
In-Reply-To: <143042.patch.65e85478f3c8@nixpkgs.nixlore.dev>
References: <143042@nixpkgs.nixlore.dev> <143042.patch.65e85478f3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143042#discussion_r737015312
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -36,7 +36,7 @@
>  , xcbutil
>  , xcbutilwm
>  , xz
> -, buildManPages ? true, ruby
> +, buildManpages ? true, ruby

why?
