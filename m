From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Mon, 04 Jul 2022 14:17:39 +0000
Message-ID: <178171.rc913049178@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r913049178
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-build-profiler/default.nix b/pkgs/development/python-modules/nix-build-profiler/default.nix
> @@ -0,0 +1,44 @@
> +{ lib

Can you break this off into a separate PR? IIUC it is unrelated other than being used to debug the creation of this PR. Feel free to tag me for review.
