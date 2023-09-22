From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.haskell-tools-nvim -> 1.9.1-1 -> 2.3.0-1
Date: Fri, 22 Sep 2023 16:32:57 +0000
Message-ID: <256325.rc1334603204@nixpkgs.nixlore.dev>
In-Reply-To: <256325.rc1334582625@nixpkgs.nixlore.dev>
References: <256325@nixpkgs.nixlore.dev> <256325.rc1334582625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256325#discussion_r1334603204
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -219,6 +219,9 @@
>  
>  - `networking.networkmanager.firewallBackend` was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
>  
> +- Package `luaPackages.haskell-tools-nvim` has been updated to version 2.

Haha yeah, I wasn't sure if I should add it either - maybe the checklist in the PR template should be made a bit more clear on this.
