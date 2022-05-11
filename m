From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pypiserver:_1.4.2_->_1.5.0,_add_SuperSandro2000?= =?utf-8?q?_as_maintainer,_add_to=E2=80=A6?=
Date: Wed, 11 May 2022 01:11:24 +0000
Message-ID: <172417.rc869788906@nixpkgs.nixlore.dev>
In-Reply-To: <172417.patch.7c05d1c9db40@nixpkgs.nixlore.dev>
References: <172417@nixpkgs.nixlore.dev> <172417.patch.7c05d1c9db40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172417#discussion_r869788906
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
> @@ -1,15 +1,24 @@
> -{ buildPythonPackage, fetchFromGitHub, lib, passlib, pytestCheckHook, setuptools
> -, setuptools-git, twine, webtest }:
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, lib
> +, httpx

Unused.

```suggestion
```
