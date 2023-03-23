From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Thu, 23 Mar 2023 23:40:34 +0000
Message-ID: <206472.rc1146979226@nixpkgs.nixlore.dev>
In-Reply-To: <206472.rc1145772343@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.rc1145772343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1146979226
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/decker/default.nix b/pkgs/applications/misc/decker/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, fetchpatch

I forgot to take that out. Whoops...
