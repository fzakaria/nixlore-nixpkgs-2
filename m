From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Wed, 08 Jun 2022 11:40:19 +0000
Message-ID: <140777.rc892253064@nixpkgs.nixlore.dev>
In-Reply-To: <140777.rc892129845@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev> <140777.rc892129845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r892253064
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
> @@ -1,107 +1,98 @@
> [...]
> +      ocamlPackages.speex
> +      ocamlPackages.srt
> +      ocamlPackages.ssl
> +      ocamlPackages.taglib
> +      ocamlPackages.theora
> +      ocamlPackages.vorbis
> +      ocamlPackages.xmlplaylist
> +      # ocamlPackages.posix-time2

lmao. that, would explain it... thanks
