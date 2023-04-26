From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xen:_mark_EOL_=E2=89=A4_4.15,_add_known_CVEs_in?= =?utf-8?q?_nixpkgs?=
Date: Wed, 26 Apr 2023 11:51:55 +0000
Message-ID: <228308.rc1177764205@nixpkgs.nixlore.dev>
In-Reply-To: <228308.rc1177758252@nixpkgs.nixlore.dev>
References: <228308@nixpkgs.nixlore.dev> <228308.rc1177758252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228308#discussion_r1177764205
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -246,8 +246,19 @@ stdenv.mkDerivation (rec {
>      platforms = [ "x86_64-linux" ];
>      maintainers = with lib.maintainers; [ eelco oxij ];

Agreed.
