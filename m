From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Tue, 25 Jul 2023 11:46:18 +0000
Message-ID: <245368.rc1273411764@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.9a6837d6029e@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.9a6837d6029e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1273411764
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/manual.md.in b/doc/manual.md.in
> @@ -12,3 +12,8 @@ stdenv.md
>  builders.md
>  contributing.md
>  ```
> +
> +```{=include=} appendix

@infinisil it ended up as an appendix as that's what the RFC [mandates](https://github.com/7c6f434c/rfcs/blob/platform-support-tiers/rfcs/0046-platform-support-tiers.md#concrete-actions).
