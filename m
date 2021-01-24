From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages: init xenstore, xenstore_transport, vchan, tls-mirage, conduit-mirage and cohttp-mirage
Date: Sun, 24 Jan 2021 10:23:51 +0000
Message-ID: <109621.rc563270363@nixpkgs.nixlore.dev>
In-Reply-To: <109621.rc563192555@nixpkgs.nixlore.dev>
References: <109621@nixpkgs.nixlore.dev> <109621.rc563192555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109621#discussion_r563270363
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/vchan/default.nix b/pkgs/development/ocaml-modules/vchan/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    lwt
> +    cstruct
> +    io-page
> +    mirage-flow
> +    xenstore
> +    xenstore_transport
> +    sexplib
> +    cmdliner

Fixed.
