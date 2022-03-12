From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Sat, 12 Mar 2022 22:43:58 +0000
Message-ID: <163588.rc825360151@nixpkgs.nixlore.dev>
In-Reply-To: <163588.patch.d759e894b294@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.patch.d759e894b294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r825360151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-api/default.nix b/pkgs/development/python-modules/pip-api/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    virtualenv
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pip_api"
> +  ];
> +
> +

```suggestion

```
