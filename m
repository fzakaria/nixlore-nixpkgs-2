From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didyoumean: init at 1.1.0
Date: Mon, 18 Apr 2022 02:28:38 +0000
Message-ID: <169146.rc851843836@nixpkgs.nixlore.dev>
In-Reply-To: <169146.rc851842331@nixpkgs.nixlore.dev>
References: <169146@nixpkgs.nixlore.dev> <169146.rc851842331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169146#discussion_r851843836
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/didyoumean/default.nix b/pkgs/tools/misc/didyoumean/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, rustPlatform, fetchFromGitHub }:

Thanks! Old habits die hard 🤪
