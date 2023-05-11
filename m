From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathcomp-infotheo: init at 0.5.1
Date: Thu, 11 May 2023 12:28:05 +0000
Message-ID: <231077.rc1191101454@nixpkgs.nixlore.dev>
In-Reply-To: <231077.patch.8a6c351d3c4c@nixpkgs.nixlore.dev>
References: <231077@nixpkgs.nixlore.dev> <231077.patch.8a6c351d3c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231077#discussion_r1191101454
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -86,6 +86,7 @@ let
>        mathcomp-tarjan = callPackage ../development/coq-modules/mathcomp-tarjan {};
>        mathcomp-word = callPackage ../development/coq-modules/mathcomp-word {};
>        mathcomp-zify = callPackage ../development/coq-modules/mathcomp-zify {};
> +      mathcomp-infotheo = callPackage ../development/coq-modules/mathcomp-infotheo {};

Please try to keep this list (locally) sorted.
