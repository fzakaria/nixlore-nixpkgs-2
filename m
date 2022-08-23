From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Tue, 23 Aug 2022 13:04:24 +0000
Message-ID: <187884.rc952600190@nixpkgs.nixlore.dev>
In-Reply-To: <187884.rc952593704@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev> <187884.rc952593704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#discussion_r952600190
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -94,6 +94,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  ## Backward Incompatibilities {#sec-release-22.11-incompatibilities}
>  
> +- nixpkgs now requires nix 2.3 or newer.

Thanks, I didn't know that Nixpkgs and Nix are to be capitalized. Learned something along the way ;)
