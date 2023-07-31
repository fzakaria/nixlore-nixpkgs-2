From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 15:05:52 +0000
Message-ID: <245368.rc1279445660@nixpkgs.nixlore.dev>
In-Reply-To: <245368.rc1273410180@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.rc1273410180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279445660
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,87 @@
> [...]
> +**TODO**: this seems to not be entirely true for Hydra, but true for OfBorg.
> +
> +- `x86_64-linux`, `gcc` + `glibc`
> +
> +## Tier 2 {#platform-support-tier-2}
> +
> +Many of the packages are required to build successfully on these platforms in CI, the rest are supported on a best-effort basis by dedicated platform maintainers.
> +**TODO**: link teams

See https://github.com/NixOS/rfcs/pull/46#issuecomment-1649784808
