From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt5: 5.15.0 -> 5.15.2
Date: Mon, 07 Dec 2020 00:42:25 +0000
Message-ID: <106118.rc537163060@nixpkgs.nixlore.dev>
In-Reply-To: <106118.rc537161284@nixpkgs.nixlore.dev>
References: <106118@nixpkgs.nixlore.dev> <106118.rc537161284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106118#discussion_r537163060
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -79,13 +79,6 @@ let
>      qtserialport = [ ./qtserialport.patch ];
>      qtwebengine = [
>        # Fix build with bison-3.7: https://code.qt.io/cgit/qt/qtwebengine-chromium.git/commit/?id=1a53f599

removed
