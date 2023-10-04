From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-hl7: init at 0.4.5
Date: Wed, 04 Oct 2023 15:33:29 +0000
Message-ID: <259013.rc1346081544@nixpkgs.nixlore.dev>
In-Reply-To: <259013.patch.7504dd4113a3@nixpkgs.nixlore.dev>
References: <259013@nixpkgs.nixlore.dev> <259013.patch.7504dd4113a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259013#discussion_r1346081544
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hl7/default.nix b/pkgs/development/python-modules/python-hl7/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pythonOlder
> +, pytestCheckHook
> +, setuptools
> +, wheel

```suggestion
```
