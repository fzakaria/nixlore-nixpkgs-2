From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Mon, 07 Aug 2023 07:08:07 +0000
Message-ID: <194908.rc1285461200@nixpkgs.nixlore.dev>
In-Reply-To: <194908.rc1285195151@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.rc1285195151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1285461200
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/darwin.nix b/pkgs/applications/networking/browsers/firefox-bin/darwin.nix
> @@ -0,0 +1,77 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, config
> +, curl
> +, adwaita-icon-theme

Fixed :+1:
