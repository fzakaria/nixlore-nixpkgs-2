From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sun, 28 May 2023 23:02:58 +0000
Message-ID: <234651.rc1208682853@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1208653430@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1208653430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1208682853
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -312,4 +312,63 @@ rec {
>        };
>      in self;
>  
> +  /* Define a new builder with fixed-poinw style input support

Addressed.
