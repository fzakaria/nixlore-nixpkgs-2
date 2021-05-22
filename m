From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyxt: Version 2 pre-release-7 -> 2.0.0
Date: Sat, 22 May 2021 15:21:43 +0000
Message-ID: <124024.rc637416223@nixpkgs.nixlore.dev>
In-Reply-To: <124024.patch.33f1a43311e0@nixpkgs.nixlore.dev>
References: <124024@nixpkgs.nixlore.dev> <124024.patch.33f1a43311e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124024#discussion_r637416223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -194,10 +194,10 @@ let lispPackages = rec {
> [...]
> -      rev = "940a5f9a19770771cf29f8fa7505e99c3a242b67";
> -      sha256 = "sha256:0d5mawka26gwi9nb45x1n33vgskwyn46jrvfz7nzmm2jfaq4ipn6";
> -      # Version 2 pre-release 7
> -      # date = "2021-05-06T11:30:27Z";
> +      rev = "${version}";
> +      sha256 = "sha256-eSRNfzkAzGTorLjdHo1LQEKLx4ASdv3RGXIFZ5WFIXk=";
> +      # Version 2.0.0
> +      # date = "2021-05-20";

```suggestion
```
