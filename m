From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dropwatch. 1.5.1 -> 1.5.3
Date: Wed, 21 Apr 2021 01:00:21 +0000
Message-ID: <119989.rc617130677@nixpkgs.nixlore.dev>
In-Reply-To: <119989.patch.65c5d2c8b557@nixpkgs.nixlore.dev>
References: <119989@nixpkgs.nixlore.dev> <119989.patch.65c5d2c8b557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119989#discussion_r617130677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dropwatch/default.nix b/pkgs/os-specific/linux/dropwatch/default.nix
> @@ -25,6 +42,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/nhorman/dropwatch";
>      license = licenses.gpl2;

gpl2Only or gpl2Plus?
