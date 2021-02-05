From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: Added package prometheus-slurm-exporter
Date: Fri, 05 Feb 2021 11:13:15 +0000
Message-ID: <112010.rc570894702@nixpkgs.nixlore.dev>
In-Reply-To: <112010.patch.bb3e04aacd18@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev> <112010.patch.bb3e04aacd18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010#discussion_r570894702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7891,6 +7891,12 @@
>      githubId = 3621083;
>      name = "Roosembert (Roosemberth) Palacios";
>    };
> +  rovanion = {

Please put this into a separate commit with the message ``maintainers: add rovanion``.
