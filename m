From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 22:10:27 +0000
Message-ID: <118172.rc605252581@nixpkgs.nixlore.dev>
In-Reply-To: <118172.rc605243681@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.rc605243681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605252581
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -24,5 +24,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Only;
>      platforms = with platforms; linux ++ freebsd ++ openbsd ++ darwin;

updated
