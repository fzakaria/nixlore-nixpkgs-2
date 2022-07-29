From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.doit: 0.35.0 -> 0.36.0
Date: Fri, 29 Jul 2022 18:27:07 +0000
Message-ID: <183087.rc933524352@nixpkgs.nixlore.dev>
In-Reply-To: <183087@nixpkgs.nixlore.dev>
References: <183087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183087#discussion_r933524352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doit/tests.nix b/pkgs/development/python-modules/doit/tests.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  checkInputs = [
> +    cloudpickle
> +    configclass
> +    doit-py
> +    mergedict
> +    mock
> +    pyflakes

```suggestion
```
