From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.0.0_=E2=86=92_4.0.1?=
Date: Wed, 01 Jun 2022 05:43:50 +0000
Message-ID: <175494.rc886336913@nixpkgs.nixlore.dev>
In-Reply-To: <175494.patch.319fde0d4e68@nixpkgs.nixlore.dev>
References: <175494@nixpkgs.nixlore.dev> <175494.patch.319fde0d4e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175494#discussion_r886336913
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -5,7 +5,7 @@
>  
>  ocamlPackages.buildDunePackage rec {
>    pname = "soupault";
> -  version = "4.0.0";
> +  version = "4.0.1";
>  
>    useDune2 = true;

```suggestion
```

This line may not be needed any longer.
