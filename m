From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbx: 0.4.1
Date: Fri, 11 Mar 2022 22:56:00 +0000
Message-ID: <163709.rc825177977@nixpkgs.nixlore.dev>
In-Reply-To: <163709.patch.2f47c9b23db5@nixpkgs.nixlore.dev>
References: <163709@nixpkgs.nixlore.dev> <163709.patch.2f47c9b23db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163709#discussion_r825177977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbx/default.nix b/pkgs/development/python-modules/dbx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, fetchPypi
> +, databricks-cli
> +, scipy
> +, pathpy
> +, tqdm
> +, mlflow
> +, azure-identity
> +, ruamel_yaml

```suggestion
, ruamel-yaml
```
