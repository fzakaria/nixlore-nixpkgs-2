From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Thu, 15 Apr 2021 19:47:50 +0000
Message-ID: <119555.rc614347588@nixpkgs.nixlore.dev>
In-Reply-To: <119555@nixpkgs.nixlore.dev>
References: <119555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119555#discussion_r614347588
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smhi/default.nix b/pkgs/development/python-modules/smhi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    coverage
> +    flake8
> +    mock
> +    pyflakes
> +    pylint
> +    pytest
> +    pytest-asyncio
> +    pytest-cov

Those look like check inputs.
