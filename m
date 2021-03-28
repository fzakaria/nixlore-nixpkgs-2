From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Sun, 28 Mar 2021 21:14:48 +0000
Message-ID: <117902.rc602933492@nixpkgs.nixlore.dev>
In-Reply-To: <117902.patch.be2cb0796390@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev> <117902.patch.be2cb0796390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#discussion_r602933492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -143,59 +142,56 @@ let lispPackages = rec {
> [...]
> +                    trivial-types
> +                    unix-opts
> +                    cl-html-diff
> +                    hu_dot_dwim_dot_defclass-star
> +                    cl-custom-hash-table
> +                    fset
> +                    cl-cffi-gtk
> +                    cl-webkit2

Please fix this formatting.
