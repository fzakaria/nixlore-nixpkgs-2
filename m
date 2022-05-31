From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.json-data-encoding: 0.10 -> 0.11
Date: Tue, 31 May 2022 07:33:53 +0000
Message-ID: <165628.rc885298061@nixpkgs.nixlore.dev>
In-Reply-To: <165628.patch.b42d90f23cb3@nixpkgs.nixlore.dev>
References: <165628@nixpkgs.nixlore.dev> <165628.patch.b42d90f23cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165628#discussion_r885298061
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/json-data-encoding/default.nix b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    src = fetchFromGitLab {
>      owner = "nomadic-labs";
>      repo = "json-data-encoding";
>      rev = "${version}";
> -    sha256 = "0m0xx382wr44wz7gxf7mpfjx2w287pvqhg2lfvzmclfq3y5iy6mx";
> +    sha256 = "sha256-4FNUU82sq3ylgw0lxHlwi1OV58NRRh9zJqE47YyQZSc=";
>    };
>    useDune2 = true;

```suggestion
```
