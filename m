From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdlib: 1.6.0 -> 1.6.9
Date: Wed, 28 Oct 2020 16:31:11 +0000
Message-ID: <101948.rc513588990@nixpkgs.nixlore.dev>
In-Reply-To: <101948.patch.2a184865c54d@nixpkgs.nixlore.dev>
References: <101948@nixpkgs.nixlore.dev> <101948.patch.2a184865c54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101948#discussion_r513588990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    pname = "tdlib";
>  
>    src = fetchFromGitHub {
>      owner = "tdlib";
>      repo = "td";
>      rev = "v${version}";
> -    sha256 = "0zlzpl6fgszg18kwycyyyrnkm255dvc6fkq0b0y32m5wvwwl36cv";
> +    sha256 = "32f2338bd199dd06a1b4b5f1ad14f2d4f2868f01";

The has is wrong.
