From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohomekit: init at 0.2.60
Date: Sat, 16 Jan 2021 21:40:47 +0000
Message-ID: <108505.rc559042996@nixpkgs.nixlore.dev>
In-Reply-To: <108505.rc552904671@nixpkgs.nixlore.dev>
References: <108505@nixpkgs.nixlore.dev> <108505.rc552904671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108505#discussion_r559042996
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
> @@ -0,0 +1,48 @@
> +{ lib
> +, buildPythonPackage
> +, cryptography
> +, fetchFromGitHub
> +, poetry
> +, pytest-aiohttp
> +, pytestCheckHook

Added, thanks.
