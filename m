From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jja: init at 0.3.2
Date: Mon, 27 Mar 2023 00:12:10 +0000
Message-ID: <223263.rc1148680369@nixpkgs.nixlore.dev>
In-Reply-To: <223263.patch.730ccdebfa38@nixpkgs.nixlore.dev>
References: <223263@nixpkgs.nixlore.dev> <223263.patch.730ccdebfa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223263#discussion_r1148680369
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/jja/default.nix b/pkgs/tools/games/jja/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv

put stdenv in the next line like the others
