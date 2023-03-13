From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-linux 1.3.1 -> 1.6.1
Date: Mon, 13 Mar 2023 16:17:58 +0000
Message-ID: <221009.rc1134248589@nixpkgs.nixlore.dev>
In-Reply-To: <221009.patch.c2f253c9abfa@nixpkgs.nixlore.dev>
References: <221009@nixpkgs.nixlore.dev> <221009.patch.c2f253c9abfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221009#discussion_r1134248589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix
> @@ -14,7 +14,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "whatsapp-for-linux";
> -  version = "1.3.1";
> +  version = "1.6.1";
>  
>    src = fetchFromGitHub {

The hash must be updated
