From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-cluster: 1.0.1 -> 1.0.2
Date: Fri, 22 Jul 2022 14:37:03 +0000
Message-ID: <181382.rc927716911@nixpkgs.nixlore.dev>
In-Reply-To: <181382.patch.78873bd8e4d1@nixpkgs.nixlore.dev>
References: <181382@nixpkgs.nixlore.dev> <181382.patch.78873bd8e4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181382#discussion_r927716911
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs-cluster/default.nix b/pkgs/applications/networking/ipfs-cluster/default.nix
> @@ -2,15 +2,15 @@
> [...]
> -  version = "1.0.1";
> +  version = "1.0.2";
>  
> -  vendorSha256 = "sha256-V+fqyrol+hXjjaCBlAs6f7FeqBqa2jTmMO2bvb6HfgY=";
> +  vendorSha256 = "sha256-4pCJnQ/X5bvlgyHcRVZ8LyOexaKmz+1xAntMpZCpvd0=";
>  
>    src = fetchFromGitHub {
>      owner = "ipfs";

The repo is moved to https://github.com/ipfs-cluster/ipfs-cluster/, will be nice to update this as well.
