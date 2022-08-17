From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.flax: update dependencies
Date: Wed, 17 Aug 2022 11:42:31 +0000
Message-ID: <186937.rc947825206@nixpkgs.nixlore.dev>
In-Reply-To: <186937.patch.bd442c982088@nixpkgs.nixlore.dev>
References: <186937@nixpkgs.nixlore.dev> <186937.patch.bd442c982088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186937#discussion_r947825206
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -23,13 +24,19 @@ buildPythonPackage rec {
>      sha256 = "sha256-t24JZ08EmvuAINZC26OQI1icklUhUkfz6ZRKPr2COAw=";

```suggestion
    sha256 = "sha256-egTYYFZxhE/Kk7jXRi1HmjCjyFia2LoRigH042isDu0=";
```
