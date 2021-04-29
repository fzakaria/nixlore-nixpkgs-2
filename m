From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Thu, 29 Apr 2021 01:09:49 +0000
Message-ID: <120802.rc622669596@nixpkgs.nixlore.dev>
In-Reply-To: <120802.rc620932480@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.rc620932480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r622669596
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xine-lib/default.nix b/pkgs/development/libraries/xine-lib/default.nix
> @@ -1,43 +1,87 @@
> [...]
> -
>    enableParallelBuilding = true;
>  
>    meta = with lib; {
>      homepage = "http://www.xine-project.org/";
>      description = "A high-performance, portable and reusable multimedia playback engine";
> -    platforms = platforms.linux;
>      license = with licenses; [ gpl2 lgpl2 ];

Nope. Just alphabetical ordering.
