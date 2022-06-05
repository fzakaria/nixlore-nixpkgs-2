From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86+: 5.01-coreboot-002 -> 6.00-beta2
Date: Sun, 05 Jun 2022 20:14:59 +0000
Message-ID: <176049.rc889732364@nixpkgs.nixlore.dev>
In-Reply-To: <176049.patch.8487b21ffbfa@nixpkgs.nixlore.dev>
References: <176049@nixpkgs.nixlore.dev> <176049.patch.8487b21ffbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176049#discussion_r889732364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -48,4 +48,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Matrix Synapse now requires entries in the `state_group_edges` table to be unique, in order to prevent accidentally introducing duplicate information (for example, because a database backup was restored multiple times). If your Synapse database already has duplicate rows in this table, this could fail with an error and require manual remediation.
>  
> +- memtest86+ was updated from 5.00-coreboot-002 to 6.00-beta2, and is now from upstream instead of coreboot as coreboot's

you are missing a verb here.
