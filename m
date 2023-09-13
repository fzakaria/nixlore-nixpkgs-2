From: "Abdiramen" <Abdiramen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: 1.0.0 -> 1.0.1
Date: Wed, 13 Sep 2023 14:51:44 +0000
Message-ID: <254873.rc1324640517@nixpkgs.nixlore.dev>
In-Reply-To: <254873.rc1324547366@nixpkgs.nixlore.dev>
References: <254873@nixpkgs.nixlore.dev> <254873.rc1324547366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254873#discussion_r1324640517
X-GitHub-Login: Abdiramen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -35,19 +35,19 @@ stdenvNoCC.mkDerivation rec {
>      sources = {
>        "aarch64-darwin" = fetchurl {
>          url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
> -        hash = "sha256-Bd8KL1IbWBRiMZq4YPhNLdhBOqRReCFeUPAilLfk0TM=";
> +        hash = "sha256-6qSq/mR+f8wlrMwHqNEZhStULISmVidetR3LGwPYfv8=";

updated here: https://github.com/NixOS/nixpkgs/pull/254873/commits/a57315eed02fda5e5c0a3139fe6ab5beb438a11f
