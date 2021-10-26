From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 13:14:01 +0000
Message-ID: <142950.rc736526141@nixpkgs.nixlore.dev>
In-Reply-To: <142950.patch.3d14a076afe9@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.patch.3d14a076afe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736526141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/yuscii/default.nix b/pkgs/development/ocaml-modules/yuscii/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    alcotest
> +    fmt
> +    uutf
> +  ];
> +  doCheck = true;
> +
> +  meta = {
> +    description = "";

Missing.
