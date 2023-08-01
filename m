From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Tue, 01 Aug 2023 10:27:33 +0000
Message-ID: <245368.rc1280431190@nixpkgs.nixlore.dev>
In-Reply-To: <245368.rc1273410481@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.rc1273410481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1280431190
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,87 @@
> [...]
> +- `wasm-wasi`
> +- `powerpc64le-linux`, `gcc`+`glibc`
> +
> +## Tier 7 {#platform-support-tier-7}
> +
> +No current support, but previous support or clear path to add support.
> +
> +- `aarch64-darwin`

Well, it's inaccurate until someone fixes it, and seeing how nothing has happened in 3 years, this PR might at least get some things moving.
