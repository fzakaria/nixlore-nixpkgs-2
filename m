From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-cacheops: init at 5.1
Date: Sat, 20 Mar 2021 16:03:10 +0000
Message-ID: <115916.rc598128383@nixpkgs.nixlore.dev>
In-Reply-To: <115916.patch.fa72f6c4c498@nixpkgs.nixlore.dev>
References: <115916@nixpkgs.nixlore.dev> <115916.patch.fa72f6c4c498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115916#discussion_r598128383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
> @@ -0,0 +1,37 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, lib
> +, django
> +, funcy
> +, redis
> +, six
> +, mock

```suggestion
```
