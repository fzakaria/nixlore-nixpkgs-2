From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.reglang: init at 1.1.2
Date: Tue, 08 Jun 2021 12:26:39 +0000
Message-ID: <126106.rc647388964@nixpkgs.nixlore.dev>
In-Reply-To: <126106.rc647151331@nixpkgs.nixlore.dev>
References: <126106@nixpkgs.nixlore.dev> <126106.rc647151331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126106#discussion_r647388964
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -70,6 +70,7 @@ let
>        pocklington = callPackage ../development/coq-modules/pocklington {};
>        QuickChick = callPackage ../development/coq-modules/QuickChick {};
>        relation-algebra = callPackage ../development/coq-modules/relation-algebra {};
> +      reglang = callPackage ../development/coq-modules/reglang {};

Oops, my bad.
