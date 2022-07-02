From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offpunk: init at 1.4
Date: Sat, 02 Jul 2022 18:29:30 +0000
Message-ID: <179888.rc912388695@nixpkgs.nixlore.dev>
In-Reply-To: <179888.rc912364269@nixpkgs.nixlore.dev>
References: <179888@nixpkgs.nixlore.dev> <179888.rc912364269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179888#discussion_r912388695
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
> @@ -0,0 +1,46 @@
> +{stdenv, testVersion, makeWrapper, python3, lib, fetchFromGitea, timg, less, offpunk, ...}:

fixed
