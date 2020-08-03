From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] real_time_config_quick_scan:unstable-2020-08-03 -> unstable-2020-07-23
Date: Mon, 03 Aug 2020 21:38:54 +0000
Message-ID: <94621.rc464676203@nixpkgs.nixlore.dev>
In-Reply-To: <94621.rc464671675@nixpkgs.nixlore.dev>
References: <94621@nixpkgs.nixlore.dev> <94621.rc464671675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94621#discussion_r464676203
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
> @@ -24,20 +25,25 @@ stdenv.mkDerivation rec {
>      install -Dm 755 "$i" "$out/share/$i"

Oops, sorry!
