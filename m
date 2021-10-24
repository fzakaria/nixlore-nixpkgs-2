From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carp: 0.5.0 -> 0.5.3
Date: Sun, 24 Oct 2021 19:10:51 +0000
Message-ID: <142712.rc735158445@nixpkgs.nixlore.dev>
In-Reply-To: <142712.patch.483fc795203f@nixpkgs.nixlore.dev>
References: <142712@nixpkgs.nixlore.dev> <142712.patch.483fc795203f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142712#discussion_r735158445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
> @@ -3,13 +3,13 @@
>  haskellPackages.mkDerivation rec {
>  
>    pname = "carp";

```suggestion
  pname = "carp";
```
