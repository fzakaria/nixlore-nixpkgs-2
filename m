From: "jmercouris" <jmercouris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lisp-packages.nix: update Nyxt
Date: Wed, 28 Jul 2021 10:16:37 +0000
Message-ID: <131665.rc678167696@nixpkgs.nixlore.dev>
In-Reply-To: <131665.rc677414128@nixpkgs.nixlore.dev>
References: <131665@nixpkgs.nixlore.dev> <131665.rc677414128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131665#discussion_r678167696
X-GitHub-Login: jmercouris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -194,7 +194,7 @@ let lispPackages = rec {
>        owner = "atlas-engineer";
>        repo = "nyxt";
>        rev = "${version}";
> -      sha256 = "sha256-eSRNfzkAzGTorLjdHo1LQEKLx4ASdv3RGXIFZ5WFIXk=";
> +      sha256 = "sha256:0kzm05swhyb197cjfd3iglf60b997sx7v95yxzyq483jxqbcxm0r";

I simply pasted what Nix reported to me on error. If I should not have "sha256:" in the string, that is fine with me. I don't see the difference really.
