From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Sun, 21 Mar 2021 03:47:56 +0000
Message-ID: <110491.rc598215751@nixpkgs.nixlore.dev>
In-Reply-To: <110491.patch.4e8641a41505@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.patch.4e8641a41505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r598215751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -65,6 +125,21 @@ A derivation can then be written using `agdaPackages.mkDerivation`. This has sim
>  * `libraryName` should be the name that appears in the `*.agda-lib` file, defaulting to `pname`.
>  * `libraryFile` should be the file name of the `*.agda-lib` file, defaulting to `${libraryName}.agda-lib`.
>  
> +Here is an example `default.nix`
> +
> +```

```suggestion
```nix
```
