From: "Intuinewin" <Intuinewin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfupdate: init at 0.6.7
Date: Tue, 09 May 2023 15:32:25 +0000
Message-ID: <230852.rc1188787529@nixpkgs.nixlore.dev>
In-Reply-To: <230852.rc1188756710@nixpkgs.nixlore.dev>
References: <230852@nixpkgs.nixlore.dev> <230852.rc1188756710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230852#discussion_r1188787529
X-GitHub-Login: Intuinewin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tfupdate/default.nix b/pkgs/applications/networking/cluster/tfupdate/default.nix
> @@ -0,0 +1,25 @@
> +{ buildGoModule, lib, fetchFromGitHub, gitUpdater }:

Thanks!
