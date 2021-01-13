From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enum4linux-ng: init at 1.0.0
Date: Wed, 13 Jan 2021 20:06:01 +0000
Message-ID: <109091.rc556796907@nixpkgs.nixlore.dev>
In-Reply-To: <109091.rc556114636@nixpkgs.nixlore.dev>
References: <109091@nixpkgs.nixlore.dev> <109091.rc556114636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109091#discussion_r556796907
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enum4linux-ng/default.nix b/pkgs/tools/security/enum4linux-ng/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, buildPythonApplication
> +, fetchFromGitHub
> +, impacket
> +, ldap3
> +, pyyaml
> +, samba
> +, stdenv

Removed, thanks.
