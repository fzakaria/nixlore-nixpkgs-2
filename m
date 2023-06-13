From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-one-mono: 1.2.0 -> 1.2.1
Date: Tue, 13 Jun 2023 10:44:42 +0000
Message-ID: <237504.rc1227922499@nixpkgs.nixlore.dev>
In-Reply-To: <237504.patch.30dbe2195975@nixpkgs.nixlore.dev>
References: <237504@nixpkgs.nixlore.dev> <237504.patch.30dbe2195975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237504#discussion_r1227922499
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation rec {
>      homepage = "https://github.com/intel/intel-one-mono";
>      changelog = "https://github.com/intel/intel-one-mono/releases/tag/V${version}";

This line needs to be updated as well
