From: "joachimschmidt557" <joachimschmidt557@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timew-sync-server: init at 1.0.0
Date: Sun, 09 May 2021 13:50:31 +0000
Message-ID: <122168.rc628893457@nixpkgs.nixlore.dev>
In-Reply-To: <122168.rc628795261@nixpkgs.nixlore.dev>
References: <122168@nixpkgs.nixlore.dev> <122168.rc628795261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122168#discussion_r628893457
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timew-sync-server/default.nix b/pkgs/applications/misc/timew-sync-server/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Will do!
