From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Tue, 27 Jun 2023 13:19:32 +0000
Message-ID: <240007.rc1243727969@nixpkgs.nixlore.dev>
In-Reply-To: <240007.patch.b7128ef55149@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev> <240007.patch.b7128ef55149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#discussion_r1243727969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -34,11 +30,10 @@ buildPythonPackage rec {
> [...]
>      rev = "v${version}";
> -    hash = "sha256-p3Dpmb0BST1nbh42q/eK/DjQqoIPHvNr2KllRpTgFFw=";
> +    hash = "sha256-RNWCZQjcse415SSNkHhMWckDcBJGFZnjisckF7gbYY8=";
>    };
>  
>    nativeBuildInputs = [
> -    pythonRelaxDepsHook
>    ];

```suggestion
```
