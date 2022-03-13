From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Sun, 13 Mar 2022 00:32:28 +0000
Message-ID: <163352.rc825368564@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc824320370@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc824320370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r825368564
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,59 @@
> +{ lib, stdenvNoCC, jdk11, makeWrapper, makeDesktopItem, fetchzip, fetchgit, unzip, copyDesktopItems }:

Thx for the tip, done!
