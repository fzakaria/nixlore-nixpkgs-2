From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvimpager: init at 0.9
Date: Thu, 17 Dec 2020 12:17:03 +0000
Message-ID: <107057.rc545045704@nixpkgs.nixlore.dev>
In-Reply-To: <107057.patch.b1ae7ae2156a@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev> <107057.patch.b1ae7ae2156a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057#discussion_r545045704
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6155,6 +6155,8 @@ in
>  
>    nssmdns = callPackage ../tools/networking/nss-mdns { };
>  
> +  nvimpgaer = callPackage ../tools/misc/nvimpager { };

typo ?
