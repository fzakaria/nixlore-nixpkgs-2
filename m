From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weasyprint: 52 -> 53.4
Date: Thu, 18 Nov 2021 20:56:08 +0000
Message-ID: <146315.rc752618816@nixpkgs.nixlore.dev>
In-Reply-To: <146315.rc752452202@nixpkgs.nixlore.dev>
References: <146315@nixpkgs.nixlore.dev> <146315.rc752452202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146315#discussion_r752618816
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pytestCheckHook
> +    coverage
> +    ghostscript
> +    pillow
> +    pytest
> +    pytest-cov
> +    pytest-flake8
> +    pytest-isort

Makes sense, thanks!
