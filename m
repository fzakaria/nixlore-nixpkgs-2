From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zbctl: init at 8.0.6
Date: Thu, 15 Sep 2022 18:08:50 +0000
Message-ID: <190114.rc972290395@nixpkgs.nixlore.dev>
In-Reply-To: <190114.patch.de5fe798a8c5@nixpkgs.nixlore.dev>
References: <190114@nixpkgs.nixlore.dev> <190114.patch.de5fe798a8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190114#discussion_r972290395
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/zbctl/default.nix b/pkgs/tools/admin/zbctl/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, coreutils

Still unused
```suggestion
```
