From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vyper: init at 0.2.8
Date: Tue, 24 Nov 2020 10:38:19 +0000
Message-ID: <104758.rc529431012@nixpkgs.nixlore.dev>
In-Reply-To: <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
References: <104758@nixpkgs.nixlore.dev> <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104758#discussion_r529431012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sphinx
> +    recommonmark
> +    sphinx_rtd_theme
> +    semantic-version
> +    asttokens
> +    pycryptodome
> +    pytest_xdist
> +    pytestcov

```suggestion
    asttokens
    pycryptodome
    pytest_xdist
    pytestcov
    recommonmark
    semantic-version
    sphinx
    sphinx_rtd_theme
```
