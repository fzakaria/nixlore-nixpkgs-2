From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmtc: init at 0.2.12
Date: Sun, 07 Feb 2021 00:59:51 +0000
Message-ID: <112070.rc571511012@nixpkgs.nixlore.dev>
In-Reply-To: <112070.rc571304226@nixpkgs.nixlore.dev>
References: <112070@nixpkgs.nixlore.dev> <112070.rc571304226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112070#discussion_r571511012
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
> @@ -0,0 +1,23 @@
> +{ callPackages, fetchFromGitHub, lib, rustPlatform, stdenv }:

Does it look good now?
