From: "rajivr" <rajivr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsbackup: update unstable-2019-03-05 -> unstable-2020-09-30
Date: Tue, 10 Nov 2020 02:54:54 +0000
Message-ID: <103205.rc520253899@nixpkgs.nixlore.dev>
In-Reply-To: <103205.rc519925497@nixpkgs.nixlore.dev>
References: <103205@nixpkgs.nixlore.dev> <103205.rc519925497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103205#discussion_r520253899
X-GitHub-Login: rajivr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfsbackup/default.nix b/pkgs/tools/backup/zfsbackup/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoPackage rec {
>    pname = "zfsbackup";
> -  version = "unstable-2019-03-05";
> -  rev = "78fea6e99f0a5a4c8513d3a3d1d45fb6750cfddf";
> +  version = "unstable-2020-11-02";

Sure! will push a new update with the suggested change.
