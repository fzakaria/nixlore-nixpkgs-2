From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 251.4 -> 251.5
Date: Mon, 03 Oct 2022 11:22:03 +0000
Message-ID: <194211.rc985672073@nixpkgs.nixlore.dev>
In-Reply-To: <194211.rc985668405@nixpkgs.nixlore.dev>
References: <194211@nixpkgs.nixlore.dev> <194211.rc985668405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194211#discussion_r985672073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -137,7 +137,7 @@ stdenv.mkDerivation {
>      owner = "systemd";
>      repo = "systemd-stable";
>      rev = "v${version}";
> -    sha256 = "sha256-lfG6flT1k8LZBAdDK+cF9RjmJMkHMJquMjQK3MINFd8=";
> +    sha256 = "sha256-000000000000000000cF9RjmJMkHMJquMjQK3MINFd8=";

Silly! Why request me for review anyway?
