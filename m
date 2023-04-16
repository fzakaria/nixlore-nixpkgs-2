From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arianna: init at 1.0.0
Date: Sun, 16 Apr 2023 16:47:04 +0000
Message-ID: <226105.rc1167974736@nixpkgs.nixlore.dev>
In-Reply-To: <226105.rc1167957848@nixpkgs.nixlore.dev>
References: <226105@nixpkgs.nixlore.dev> <226105.rc1167957848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226105#discussion_r1167974736
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/arianna/default.nix b/pkgs/applications/office/arianna/default.nix
> @@ -0,0 +1,67 @@
> +{ lib
> +, mkDerivation
> +, fetchurl
> +, fetchFromGitLab

oops, fixed
