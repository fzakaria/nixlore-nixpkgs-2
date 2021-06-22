From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuna: init at 0.15
Date: Tue, 22 Jun 2021 08:01:22 +0000
Message-ID: <127656.rc655974009@nixpkgs.nixlore.dev>
In-Reply-To: <127656.rc655349364@nixpkgs.nixlore.dev>
References: <127656@nixpkgs.nixlore.dev> <127656.rc655349364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127656#discussion_r655974009
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ethtool/default.nix b/pkgs/development/python-modules/python-ethtool/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, fetchFromGitHub
> +, setuptools_scm
> +, fusepy
> +, fuse
> +, openssl
> +, pkg-config
> +, libnl
> +, nettools

Thanks, updated.
