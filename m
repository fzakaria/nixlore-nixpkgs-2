From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.0.9 -> 0.1.0
Date: Mon, 31 Jan 2022 01:20:33 +0000
Message-ID: <157217.rc795290800@nixpkgs.nixlore.dev>
In-Reply-To: <157217.rc795125151@nixpkgs.nixlore.dev>
References: <157217@nixpkgs.nixlore.dev> <157217.rc795125151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157217#discussion_r795290800
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -1,15 +1,15 @@
> [...]
>  let
> -  version = "0.0.9";
> +  version = "0.1.0";
>    assets = {
>      x86_64-darwin = {
>        asset = "scala-cli-x86_64-apple-darwin.gz";
> -      sha256 = "sha256-1KwJuapqGhMEIMwrJp2LKlpYFtl+OP9DyaMtge9ZedI=";
> +      sha256 = "sha256-YoMwtaif7q7Ht8fWRQRGeP0.3Pl5KTIUk8fGGKhelc68";

strange, it worked before 😅
