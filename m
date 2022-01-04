From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:26:24 +0000
Message-ID: <140669.rc778366443@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.5b8eb903a940@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.5b8eb903a940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778366443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/jobset.nix b/jobset.nix
> @@ -0,0 +1,16 @@
> +{ nixpkgs }:

I think we should move this into the nixos subdirectory.
