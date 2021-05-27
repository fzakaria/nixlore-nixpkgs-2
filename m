From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 17:54:33 +0000
Message-ID: <122728.rc640844685@nixpkgs.nixlore.dev>
In-Reply-To: <122728.rc640601113@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.rc640601113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r640844685
X-GitHub-Login: sternenseemann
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

We should probably move the contributor workflow to the nixpkgs manual as well then. Not sure if the maintainer workflow belongs there though (probably not, as similar documentation like the release manager documentation is also managed separately)
