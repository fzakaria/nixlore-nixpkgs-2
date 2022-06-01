From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2022.5.5 -> 2022.6.0
Date: Wed, 01 Jun 2022 18:23:06 +0000
Message-ID: <175759.rc887170648@nixpkgs.nixlore.dev>
In-Reply-To: <175759.patch.654ae85a585b@nixpkgs.nixlore.dev>
References: <175759@nixpkgs.nixlore.dev> <175759.patch.654ae85a585b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175759#discussion_r887170648
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1139,8 +1158,7 @@
>        homematicip
>      ];
>      "homewizard" = ps: with ps; [
> -      aiohwenergy

cc aiohwenergy maintainer @fabaff
