From: "joerdav" <joerdav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xc: init at 0.0.154
Date: Wed, 22 Feb 2023 14:26:43 +0000
Message-ID: <216638.rc1114400757@nixpkgs.nixlore.dev>
In-Reply-To: <216638.rc1114381866@nixpkgs.nixlore.dev>
References: <216638@nixpkgs.nixlore.dev> <216638.rc1114381866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216638#discussion_r1114400757
X-GitHub-Login: joerdav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xc/default.nix b/pkgs/development/tools/xc/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:

Good point there, thanks.
