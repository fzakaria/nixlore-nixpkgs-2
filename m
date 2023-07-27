From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/busylight: init
Date: Thu, 27 Jul 2023 06:57:45 +0000
Message-ID: <245412.rc1275814627@nixpkgs.nixlore.dev>
In-Reply-To: <245412.patch.fd182c51aa1e@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev> <245412.patch.fd182c51aa1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412#discussion_r1275814627
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitvector-for-humans/default.nix b/pkgs/development/python-modules/bitvector-for-humans/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    coverage
> +    mypy
> +  ];
> +
> +  pythonImportsCheck = [ "bitvector" ];
> +
> +  meta = {
> +    homepage = "";

Please fill this out.
