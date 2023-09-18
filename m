From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorized-logs: init at 2.6
Date: Mon, 18 Sep 2023 22:17:46 +0000
Message-ID: <255975.rc1329334913@nixpkgs.nixlore.dev>
In-Reply-To: <255975.rc1329328467@nixpkgs.nixlore.dev>
References: <255975@nixpkgs.nixlore.dev> <255975.rc1329328467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255975#discussion_r1329334913
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colorized-logs/package.nix b/pkgs/by-name/co/colorized-logs/package.nix
> @@ -0,0 +1,35 @@
> +{ cmake
> +, fetchFromGitHub
> +, lib
> +, stdenv
> +, ...

Sorry, force of habit since the last thing I did was a NixOS module.
