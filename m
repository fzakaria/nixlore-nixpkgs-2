From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.44.0 -> 0.60.0
Date: Mon, 28 Mar 2022 13:03:32 +0000
Message-ID: <165473.rc836406218@nixpkgs.nixlore.dev>
In-Reply-To: <165473.patch.d2cd6e29575e@nixpkgs.nixlore.dev>
References: <165473@nixpkgs.nixlore.dev> <165473.patch.d2cd6e29575e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165473#discussion_r836406218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -18,16 +18,17 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-LMG72XfDHA9dKiBbaB09v0rDdUKRy/Czu/lsYw6jUog=";
> +    sha256 = "1qfqn2q2bam0jrr4yqq9rb29k8qj9w9g0j9x4n8h0zp28vn7c2bq";
>    };
>  
> -  cargoSha256 = "sha256-wgaRTf+ZQ7alibCdeCjSQhhR9MC77qM1n0jakDgr114=";
> +  cargoSha256 = "sha256-gZ9r1Ryp5a7MjG9yM0pGCBYtM4GylZg7Sg9wCiB+SW0=";
> +

```suggestion
  cargoSha256 = "sha256-gZ9r1Ryp5a7MjG9yM0pGCBYtM4GylZg7Sg9wCiB+SW0=";

```
