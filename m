From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-font: 2017-03-30 -> 2.010
Date: Thu, 27 Oct 2022 17:35:26 +0000
Message-ID: <196705.rc1007179636@nixpkgs.nixlore.dev>
In-Reply-To: <196705.rc1006703655@nixpkgs.nixlore.dev>
References: <196705@nixpkgs.nixlore.dev> <196705.rc1006703655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196705#discussion_r1007179636
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/go-font/default.nix b/pkgs/data/fonts/go-font/default.nix
> @@ -1,11 +1,11 @@
>  { lib, fetchgit }:
>  
>  let
> -  version = "2017-03-30";
> +  version = "2022-06-17";

I'm in favor! I think you forgot to update the version string in the expression, though.
