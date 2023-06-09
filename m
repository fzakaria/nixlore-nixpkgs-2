From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerpn: init at unstable-2023-06-08
Date: Fri, 09 Jun 2023 12:42:19 +0000
Message-ID: <236761.rc1224250453@nixpkgs.nixlore.dev>
In-Reply-To: <236761.rc1223854319@nixpkgs.nixlore.dev>
References: <236761@nixpkgs.nixlore.dev> <236761.rc1223854319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236761#discussion_r1224250453
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lerpn/default.nix b/pkgs/tools/misc/lerpn/default.nix
> @@ -0,0 +1,23 @@
> +{ python3, lib, fetchFromGitea }:

Reasoning? nixpkgs-fmt is happy.
