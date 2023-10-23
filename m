From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-knot-exporter: 2021-08-21 -> 3.3.1; python310Packages.libknot: init at 3.3.1
Date: Mon, 23 Oct 2023 11:20:12 +0000
Message-ID: <258047.rc1368507936@nixpkgs.nixlore.dev>
In-Reply-To: <258047.patch.46b989f924f4@nixpkgs.nixlore.dev>
References: <258047@nixpkgs.nixlore.dev> <258047.patch.46b989f924f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258047#discussion_r1368507936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -313,6 +313,8 @@
>  
>  - `rome` was removed because it is no longer maintained and is succeeded by `biome`.
>  
> +- The `prometheus-knot-exporter` was migrated to a version maintained by CZ.NIC. Various metric names have changed, so checking existing rules is recommended.

Proposal.
