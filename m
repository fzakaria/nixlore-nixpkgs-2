From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Tue, 05 Oct 2021 06:01:46 +0000
Message-ID: <140532.rc721912707@nixpkgs.nixlore.dev>
In-Reply-To: <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev> <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#discussion_r721912707
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autosuspend/default.nix b/pkgs/os-specific/linux/autosuspend/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchFromGitHub, python3Packages, python3 }:
> +
> +let
> +  pythonPackages = python3Packages;
> +in


```suggestion
```

Useless.
