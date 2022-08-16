From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build
Date: Tue, 16 Aug 2022 04:21:18 +0000
Message-ID: <181727.rc946322879@nixpkgs.nixlore.dev>
In-Reply-To: <181727.rc945357213@nixpkgs.nixlore.dev>
References: <181727@nixpkgs.nixlore.dev> <181727.rc945357213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181727#discussion_r946322879
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -9,6 +9,7 @@
>  , zlib, minizip, libjpeg, libpng, libtiff, libwebp, libopus
>  , jsoncpp, protobuf, libvpx, srtp, snappy, nss, libevent
>  , alsa-lib
> +, bash

removed.
