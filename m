From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2023.9.0 -> 2023.9.3
Date: Sun, 22 Oct 2023 16:11:32 +0000
Message-ID: <260699.rc1367930715@nixpkgs.nixlore.dev>
In-Reply-To: <260699.patch.5dab9d0ffce4@nixpkgs.nixlore.dev>
References: <260699@nixpkgs.nixlore.dev> <260699.patch.5dab9d0ffce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260699#discussion_r1367930715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -3,7 +3,7 @@
>  , buildNpmPackage

applyPatches is unused
