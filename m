From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rl-2311 updates
Date: Wed, 11 Oct 2023 16:06:39 +0000
Message-ID: <260467.rc1355311035@nixpkgs.nixlore.dev>
In-Reply-To: <260467.patch.3900a743e025@nixpkgs.nixlore.dev>
References: <260467@nixpkgs.nixlore.dev> <260467.patch.3900a743e025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260467#discussion_r1355311035
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -29,72 +29,100 @@
>  - All [ROCm](https://rocm.docs.amd.com/en/latest/) packages have been updated to 5.7.0.
>    - [ROCm](https://rocm.docs.amd.com/en/latest/) package attribute sets are versioned: `rocmPackages` -> `rocmPackages_5`.
>  
> -## New Services {#sec-release-23.11-new-services}

I think keeping services is better because modules doesn't say a lot for non-experts I imagine
