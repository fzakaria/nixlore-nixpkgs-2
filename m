From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Sun, 30 May 2021 02:02:57 +0000
Message-ID: <122728.rc642006130@nixpkgs.nixlore.dev>
In-Reply-To: <122728.rc640601113@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.rc640601113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r642006130
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +    This can be done with
> +    [`regenerate-hackage-packages.sh`](../../../maintainers/scripts/haskell/regenerate-hackage-packages.sh)
> +    as described above.
> +
> +## Contributor Workflow
> +
> +(TODO: this section is to describe the type of workflow for non-committers to
> +contribute to `haskell-updates`)

I don't really like the "out of sight, out of mind" quality of the nixpkgs manual.  I think it is way too easy not to update documentation when it doesn't live near the code.

However, I agree that it probably does make the most sense for the contributor workflow to live there.
