From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkdocs: 1.0.4 -> 1.2.1
Date: Fri, 18 Jun 2021 11:25:43 +0000
Message-ID: <127314.rc654353995@nixpkgs.nixlore.dev>
In-Reply-To: <127314.rc654317111@nixpkgs.nixlore.dev>
References: <127314@nixpkgs.nixlore.dev> <127314.rc654317111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127314#discussion_r654353995
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyyaml-env-tag/default.nix b/pkgs/development/python-modules/pyyaml-env-tag/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchPypi
> +, pythonOlder
> +, pyyaml
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage
> +rec {

Thanks, line break remove.
