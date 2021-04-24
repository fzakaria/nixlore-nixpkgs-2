From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: 434 -> 436
Date: Sat, 24 Apr 2021 05:21:38 +0000
Message-ID: <120451.rc619591394@nixpkgs.nixlore.dev>
In-Reply-To: <120451.patch.c1db99140455@nixpkgs.nixlore.dev>
References: <120451@nixpkgs.nixlore.dev> <120451.patch.c1db99140455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120451#discussion_r619591394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -10,14 +10,14 @@

Please remove the unused qt5 input.
