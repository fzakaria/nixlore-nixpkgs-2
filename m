From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Thu, 23 Dec 2021 08:07:57 +0000
Message-ID: <146994.rc774390531@nixpkgs.nixlore.dev>
In-Reply-To: <146994.patch.d83369676cfa@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.patch.d83369676cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r774390531
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchPypi

No longer used after switching to the source from GitHub

```suggestion
```
