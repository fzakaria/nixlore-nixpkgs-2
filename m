From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 23:05:17 +0000
Message-ID: <205190.rc1046478376@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046427587@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046427587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046478376
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
> @@ -22,6 +22,7 @@ with pkgs; stdenv.mkDerivation {
>      docgen lists 'List manipulation functions'
>      docgen debug 'Debugging functions'
>      docgen options 'NixOS / nixpkgs option handling'
> +    docgen path 'Path functions'

Yup saw it, I might take a look
