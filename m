From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Wed, 17 Feb 2021 14:09:29 +0000
Message-ID: <104694.rc577639733@nixpkgs.nixlore.dev>
In-Reply-To: <104694.patch.4d27c0ebf7ae@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.patch.4d27c0ebf7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r577639733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,69 @@
> +{ lib
> +, buildPythonPackage, fetchPypi, fetchpatch
> +, pkg-config, cython, docutils
> +, kivy-garden
> +, mesa, mtdev, SDL2, SDL2_image, SDL2_ttf, SDL2_mixer, gst_all_1
> +, pillow, requests, pygments
> +, pytestCheckHook

```suggestion
```
