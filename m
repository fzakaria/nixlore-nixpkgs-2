From: "vgskye" <vgskye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sat, 14 Oct 2023 10:34:15 +0000
Message-ID: <261006.rc1359316483@nixpkgs.nixlore.dev>
In-Reply-To: <261006.rc1359293885@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.rc1359293885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359316483
X-GitHub-Login: vgskye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -0,0 +1,62 @@
> +{ buildNpmPackage, fetchFromGitHub, vencord, electron, pipewire, lib }:

nixpkgs-fmt doesn't reformat anything here
