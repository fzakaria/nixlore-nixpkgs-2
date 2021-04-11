From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycomfoconnect: init at 0.4
Date: Sun, 11 Apr 2021 14:48:58 +0000
Message-ID: <119126.rc611199763@nixpkgs.nixlore.dev>
In-Reply-To: <119126.patch.266a1baa49cd@nixpkgs.nixlore.dev>
References: <119126@nixpkgs.nixlore.dev> <119126.patch.266a1baa49cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119126#discussion_r611199763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycomfoconnect/default.nix b/pkgs/development/python-modules/pycomfoconnect/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, protobuf
> +, pytestCheckHook

```suggestion
```
