From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtmqtt: init mdule at 6.5.0
Date: Mon, 17 Apr 2023 13:54:19 +0000
Message-ID: <226606.rc1168738339@nixpkgs.nixlore.dev>
In-Reply-To: <226606.rc1168718778@nixpkgs.nixlore.dev>
References: <226606@nixpkgs.nixlore.dev> <226606.rc1168718778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226606#discussion_r1168738339
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
> @@ -0,0 +1,18 @@
> +{ qtModule
> +, stdenv
> +, lib
> +, fetchurl
> +, qtbase
> +, udev
> +, pkg-config
> +}:

👍
