From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 03:02:51 +0000
Message-ID: <245243.rc1292929323@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1292929323
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -145,32 +261,490 @@ for review, which allows you to sidestep this issue.
> [...]
> +The staging workflow is used for all main branches, `master` and `release-YY.MM`, with corresponding names:
> +- `master`/`release-YY.MM`
> +- `staging`/`staging-YY.MM`
> +- `staging-next`/`staging-next-YY.MM`
> +
> +# Conventions
> +
> +## Branch conventions

This section is entirely new and was sorely missing before
