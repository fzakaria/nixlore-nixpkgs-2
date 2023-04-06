From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spotdl: 4.0.7 -> 4.1.3
Date: Thu, 06 Apr 2023 13:20:47 +0000
Message-ID: <224821.rc1159788952@nixpkgs.nixlore.dev>
In-Reply-To: <224821.rc1158936740@nixpkgs.nixlore.dev>
References: <224821@nixpkgs.nixlore.dev> <224821.rc1158936740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224821#discussion_r1159788952
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ytmusicapi/default.nix b/pkgs/development/python-modules/ytmusicapi/default.nix
> @@ -37,7 +37,6 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Python API for YouTube Music";
>      homepage = "https://github.com/sigma67/ytmusicapi";
> -    changelog = "https://github.com/sigma67/ytmusicapi/releases/tag/${version}";

Please verify it is the correct URL now.
