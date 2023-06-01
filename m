From: "isaozler" <isaozler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kode-mono font added
Date: Thu, 01 Jun 2023 21:39:08 +0000
Message-ID: <234335.rc1213710404@nixpkgs.nixlore.dev>
In-Reply-To: <234335.rc1213658791@nixpkgs.nixlore.dev>
References: <234335@nixpkgs.nixlore.dev> <234335.rc1213658791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234335#discussion_r1213710404
X-GitHub-Login: isaozler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kode-mono/default.nix b/pkgs/data/fonts/kode-mono/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {

Thanks 👍
