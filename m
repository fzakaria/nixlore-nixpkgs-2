From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockatrice: 2.8.0 -> 2.8.1-beta
Date: Sat, 13 Mar 2021 00:00:41 +0000
Message-ID: <116100.rc593514341@nixpkgs.nixlore.dev>
In-Reply-To: <116100.patch.051db0e3a0a1@nixpkgs.nixlore.dev>
References: <116100@nixpkgs.nixlore.dev> <116100.patch.051db0e3a0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116100#discussion_r593514341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
> @@ -4,7 +4,7 @@
>  
>  mkDerivation rec {
>    pname = "cockatrice";
> -  version = "2021-01-26-Release-2.8.0";
> +  version = "2021-02-03-Development-2.8.1-beta";
>  
>    src = fetchFromGitHub {
>      owner = "Cockatrice";

You did not update the hash.
