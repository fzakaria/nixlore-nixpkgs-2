From: "m00wl" <m00wl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Sun, 07 May 2023 20:53:49 +0000
Message-ID: <228714.rc1186912700@nixpkgs.nixlore.dev>
In-Reply-To: <228714.patch.10396d0f86dc@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev> <228714.patch.10396d0f86dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#discussion_r1186912700
X-GitHub-Login: m00wl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
> @@ -62,12 +61,14 @@ stdenv.mkDerivation {
>      license = licenses.gpl3Plus;
>  
>      maintainers = [
> -      maintainers.eelco
> +      maintainers.das_j

fine for me.
