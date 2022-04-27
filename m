From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-gtk-themes: 2021-08-17 -> 2022-04-24
Date: Wed, 27 Apr 2022 16:10:09 +0000
Message-ID: <170525.rc859985368@nixpkgs.nixlore.dev>
In-Reply-To: <170525.patch.57db91900ede@nixpkgs.nixlore.dev>
References: <170525@nixpkgs.nixlore.dev> <170525.patch.57db91900ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170525#discussion_r859985368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/vimix/default.nix b/pkgs/data/themes/vimix/default.nix
> @@ -33,11 +36,13 @@ stdenv.mkDerivation rec {
>      runHook preInstall
>      patchShebangs .

Can we list the files or directories which need patching?
