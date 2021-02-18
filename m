From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.adb-shell: 0.3.0 -> 0.3.1
Date: Thu, 18 Feb 2021 02:06:24 +0000
Message-ID: <113393.rc578075316@nixpkgs.nixlore.dev>
In-Reply-To: <113393.patch.873476ed9caa@nixpkgs.nixlore.dev>
References: <113393@nixpkgs.nixlore.dev> <113393.patch.873476ed9caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113393#discussion_r578075316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-shell/default.nix b/pkgs/development/python-modules/adb-shell/default.nix
> @@ -1,9 +1,21 @@
> [...]
> +, fetchFromGitHub
> +, isPy3k
> +, libusb1
> +, mock
> +, pyasn1
> +, pycryptodome
> +, pytestCheckHook
> +, python

```suggestion
```
