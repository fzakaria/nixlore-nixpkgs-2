From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datasette-publish-fly: init at 1.0.2
Date: Sun, 05 Sep 2021 08:34:05 +0000
Message-ID: <136484.rc702388793@nixpkgs.nixlore.dev>
In-Reply-To: <136484.patch.19b8e4c85a48@nixpkgs.nixlore.dev>
References: <136484@nixpkgs.nixlore.dev> <136484.patch.19b8e4c85a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136484#discussion_r702388793
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasette-publish-fly/default.nix b/pkgs/development/python-modules/datasette-publish-fly/default.nix
> @@ -0,0 +1,34 @@
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, lib
> +, datasette
> +, flyctl

```suggestion
```
