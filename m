From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: add tmpOnTmpfsSize
Date: Wed, 08 Sep 2021 16:31:53 +0000
Message-ID: <136471.rc704586859@nixpkgs.nixlore.dev>
In-Reply-To: <136471.rc704580482@nixpkgs.nixlore.dev>
References: <136471@nixpkgs.nixlore.dev> <136471.rc704580482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136471#discussion_r704586859
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -2,6 +2,9 @@
>  
>  with lib;
>  
> +let

now theres 2
