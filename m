From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nebula: don't run as root; add relay support
Date: Sun, 22 Jan 2023 21:29:32 +0000
Message-ID: <208189.rc1083547819@nixpkgs.nixlore.dev>
In-Reply-To: <208189.patch.90581c977ff1@nixpkgs.nixlore.dev>
References: <208189@nixpkgs.nixlore.dev> <208189.patch.90581c977ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208189#discussion_r1083547819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -85,7 +85,11 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - The `nix.readOnlyStore` option has been renamed to `boot.readOnlyNixStore` to clarify that it configures the NixOS boot process, not the Nix daemon.
> 
> +<<<<<<< HEAD

You forgot to resolve this merge conflict
