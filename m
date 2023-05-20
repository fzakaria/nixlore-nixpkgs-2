From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Sat, 20 May 2023 18:38:31 +0000
Message-ID: <230370.rc1199645586@nixpkgs.nixlore.dev>
In-Reply-To: <230370.patch.08e108bf1a1f@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.patch.08e108bf1a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1199645586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    httpx
> +    jinja2
> +    pydantic
> +    python-dateutil
> +    pyyaml
> +    shellingham
> +    typer
> +    openapi-python-client-integration-tests

```suggestion
    colorama
    httpx
    jinja2
    pydantic
    python-dateutil
    pyyaml
    shellingham
    typer
    openapi-python-client-integration-tests
```
those are linters
