From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aperture: add aperture 0.2-beta
Date: Wed, 19 Jul 2023 11:20:29 +0000
Message-ID: <244316.rc1267932562@nixpkgs.nixlore.dev>
In-Reply-To: <244316.patch.0dc5b95e900d@nixpkgs.nixlore.dev>
References: <244316@nixpkgs.nixlore.dev> <244316.patch.0dc5b95e900d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244316#discussion_r1267932562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/aperture/default.nix b/pkgs/applications/blockchains/aperture/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-l1fpjCAg+1PGNotKrjFLoYOMEzRNXC1mfdjRPfE0DsY=";
> +  };
> +
> +  vendorHash = "sha256-tWFFmRSDUZXijAUTgR8k4EERHwIEBOyZZZ9BGXso/tU=";
> +
> +  subPackages = [ "cmd/aperture" ];
> +
> +

```suggestion

```
