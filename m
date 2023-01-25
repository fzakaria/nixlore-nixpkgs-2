From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nebula: don't run as root; add relay support
Date: Wed, 25 Jan 2023 01:11:15 +0000
Message-ID: <208189.rc1086106116@nixpkgs.nixlore.dev>
In-Reply-To: <208189.rc1083547819@nixpkgs.nixlore.dev>
References: <208189@nixpkgs.nixlore.dev> <208189.rc1083547819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208189#discussion_r1086106116
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -85,7 +85,11 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - The `nix.readOnlyStore` option has been renamed to `boot.readOnlyNixStore` to clarify that it configures the NixOS boot process, not the Nix daemon.
> 
> +<<<<<<< HEAD

Ooof, thanks!
