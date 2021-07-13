From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.hierarchy-builder: 1.0.0 -> 1.1.0
Date: Tue, 13 Jul 2021 08:39:40 +0000
Message-ID: <130023.rc668552183@nixpkgs.nixlore.dev>
In-Reply-To: <130023.patch.492e12cd2d0a@nixpkgs.nixlore.dev>
References: <130023@nixpkgs.nixlore.dev> <130023.patch.492e12cd2d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130023#discussion_r668552183
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -8,15 +8,15 @@ let mca = mkCoqDerivation {
>    pname = "analysis";
>    owner = "math-comp";
>  
> -  release."0.3.6".sha256 = "0g2j7b2hca4byz62ssgg90bkbc8wwp7xkb2d3225bbvihi92b4c5";
> +  release."0.3.9".sha256 = "sha256-uUU9diBwUqBrNRLiDc0kz0CGkwTZCUmigPwLbpDOeg4=";

same, please keep past hashes
