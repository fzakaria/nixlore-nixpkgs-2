From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: 0.pre+date=2022-08-05 -> unstable-2023-02-22
Date: Sat, 11 Mar 2023 08:56:37 +0000
Message-ID: <220553.rc1133056010@nixpkgs.nixlore.dev>
In-Reply-To: <220553.rc1133047606@nixpkgs.nixlore.dev>
References: <220553@nixpkgs.nixlore.dev> <220553.rc1133047606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220553#discussion_r1133056010
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/coop.nix b/pkgs/games/sm64ex/coop.nix
> @@ -7,13 +7,13 @@
>  
>  callPackage ./generic.nix {
>    pname = "sm64ex-coop";
> -  version = "0.pre+date=2022-08-05";
> +  version = "0.pre+date=2023-02-22";

Will change to `unstable-YYYY-MM-DD` for both sm64ex PRs to follow nixpkgs convention.
