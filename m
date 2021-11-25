From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nux: init at 0.1.4
Date: Thu, 25 Nov 2021 23:52:23 +0000
Message-ID: <147021.rc757161181@nixpkgs.nixlore.dev>
In-Reply-To: <147021.patch.c9a4c5e03289@nixpkgs.nixlore.dev>
References: <147021@nixpkgs.nixlore.dev> <147021.patch.c9a4c5e03289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147021#discussion_r757161181
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nux/default.nix b/pkgs/tools/misc/nux/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv

Stdenv isn't being used
