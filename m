From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Qt 5.15.3
Date: Sun, 31 Oct 2021 12:54:37 +0000
Message-ID: <143852.rc739806937@nixpkgs.nixlore.dev>
In-Reply-To: <143852.patch.b9331fbad922@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev> <143852.patch.b9331fbad922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852#discussion_r739806937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
> @@ -1,342 +0,0 @@
> -# DO NOT EDIT! This file is generated automatically.

Why are we switching away from this file? I think having one big file is easier to manage then 20 little json files.
