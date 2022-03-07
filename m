From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skippy-xd: refactor
Date: Mon, 07 Mar 2022 12:38:28 +0000
Message-ID: <163138.rc820664939@nixpkgs.nixlore.dev>
In-Reply-To: <163138.patch.5acd7bb90bed@nixpkgs.nixlore.dev>
References: <163138@nixpkgs.nixlore.dev> <163138.patch.5acd7bb90bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163138#discussion_r820664939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/skippy-xd/default.nix b/pkgs/tools/X11/skippy-xd/default.nix
> @@ -25,24 +32,14 @@ let
>      giflib
>      pkg-config

At least this is nativeBuildInputs.
