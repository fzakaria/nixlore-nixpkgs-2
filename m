From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Sat, 15 May 2021 08:19:06 +0000
Message-ID: <122322.rc632914833@nixpkgs.nixlore.dev>
In-Reply-To: <122322.rc632841776@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.rc632841776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632914833
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -34,4 +65,4 @@ stdenv.mkDerivation {
>      platforms = lib.platforms.linux;

Ok!
