From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update for Yandex Browser
Date: Sun, 13 Aug 2023 13:23:59 +0000
Message-ID: <248902.rc1292789132@nixpkgs.nixlore.dev>
In-Reply-To: <248902.patch.4bb91950e8a7@nixpkgs.nixlore.dev>
References: <248902@nixpkgs.nixlore.dev> <248902.patch.4bb91950e8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248902#discussion_r1292789132
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -51,11 +51,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "yandex-browser";
> -  version = "23.5.4.682-1";
> +  version = "23.7.1.1215-1";

  version = "23.7.1.1148-1";
