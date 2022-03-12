From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wllvm: 1.2.8 -> 1.3.1
Date: Sat, 12 Mar 2022 21:18:36 +0000
Message-ID: <163879.rc825352003@nixpkgs.nixlore.dev>
In-Reply-To: <163879.patch.047dc62cf385@nixpkgs.nixlore.dev>
References: <163879@nixpkgs.nixlore.dev> <163879.patch.047dc62cf385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163879#discussion_r825352003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wllvm/default.nix b/pkgs/development/tools/wllvm/default.nix
> @@ -1,13 +1,13 @@
>  { lib, python3Packages }:
>  
>  python3Packages.buildPythonApplication rec {
> -  version = "1.2.8";
> +  version = "1.3.1";
>    pname = "wllvm";
>    name = "${pname}-${version}";

```suggestion
```
