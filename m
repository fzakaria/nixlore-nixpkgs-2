From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bees: 0.6.2 -> 0.6.3
Date: Mon, 12 Oct 2020 08:27:59 +0000
Message-ID: <100257.rc503123874@nixpkgs.nixlore.dev>
In-Reply-To: <100257.rc502956761@nixpkgs.nixlore.dev>
References: <100257@nixpkgs.nixlore.dev> <100257.rc502956761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100257#discussion_r503123874
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
> @@ -2,8 +2,8 @@
>  
>  let
>  
> -  version = "0.6.2";
> -  sha256 = "05niv9rivd3j3cwcx3n3vjr85wr0l5i76giq9n54d2vdwmn8qjib";
> +  version = "0.6.3";
> +  hash = "sha256-brEjr7lhmKDCIDeLq+XP+ZTxv1RvwoUlszMSEYygxv8=";

I guess it's to have the "moving parts" together and at the file (it was like this before). What's your recommendation/preference?
