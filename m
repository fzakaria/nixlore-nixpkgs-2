From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vulkan-sdk: 1.3.254 -> 1.3.257
Date: Wed, 19 Jul 2023 18:59:45 +0000
Message-ID: <243780.rc1268543000@nixpkgs.nixlore.dev>
In-Reply-To: <243780.rc1265573686@nixpkgs.nixlore.dev>
References: <243780@nixpkgs.nixlore.dev> <243780.rc1265573686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243780#discussion_r1268543000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
>      owner = "KhronosGroup";
>      repo = "Vulkan-ValidationLayers";
>      rev = "v${version}";
> -    hash = "sha256-hh/lCXSKq8xmygVsFFOGu79DvBvBPcc1l1e5wQskK7M=";
> +    hash = "sha256-YsFhSgL/2YPq0Cbs9rFWzUf17UCfwrqLnhx7AmNNR1M=";

give it a day or four, I am not that much into vulkan to know if the update to the tmp tags is good or bad.
