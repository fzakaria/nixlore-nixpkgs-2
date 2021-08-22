From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.9.9 -> 0.9.9-1
Date: Sun, 22 Aug 2021 19:55:09 +0000
Message-ID: <135226.rc693548901@nixpkgs.nixlore.dev>
In-Reply-To: <135226.patch.81bfa2ac5f4b@nixpkgs.nixlore.dev>
References: <135226@nixpkgs.nixlore.dev> <135226.patch.81bfa2ac5f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135226#discussion_r693548901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -7,16 +7,17 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-GsGa2y718qWQlP0pLy8X3mVsFpNNnOTVQZpp4+e1RhA=";
> +    sha256 = "sha256-EmnrwBMHb9jpEZAG393yyMaFRRQJ6YYDRvsp+ATT7MY=";
>    };
>  
> -  cargoSha256 = "03lnw61pgp88iwz2gbcp8y3jvz6v94cn0ynjz6snb9jq88gf25dz";
> +  cargoHash = "sha256-WzsaUrqe7F4x+ShqG14kq78MTSWIxIMRa3pdr3RXrwk=";
> +

```suggestion
```
