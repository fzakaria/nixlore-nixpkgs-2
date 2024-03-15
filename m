From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 15 Mar 2024 19:59:32 +0000
Message-ID: <178717.rc1526777564@nixpkgs.nixlore.dev>
In-Reply-To: <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1526777564
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -581,7 +581,7 @@ rec {
>  
>  
>    # Docs in doc/builders/special/makesetuphook.section.md
> -  # See https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook
> +  # See https://nixos.org/manual/nixpkgs/unstanixble/#sec-pkgs.makeSetupHook

A wild nix appears :polar_bear: 

```suggestion
  # See https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook
```
