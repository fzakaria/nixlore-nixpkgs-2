From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-shaderfilter: v1.22 -> 2.0.0
Date: Tue, 03 Oct 2023 18:02:03 +0000
Message-ID: <248980.rc1344518770@nixpkgs.nixlore.dev>
In-Reply-To: <248980.rc1344515742@nixpkgs.nixlore.dev>
References: <248980@nixpkgs.nixlore.dev> <248980.rc1344515742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248980#discussion_r1344518770
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
> @@ -8,13 +8,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "obs-shaderfilter";
> -  version = "v1.22";
> +  version = "2.0.0";

(I got out-of-band confirmation that he'll deal with the update next week, and just wants to get a "fixed" version in ASAP so it doesn't miss the boat for 23.11)
