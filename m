From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Sat, 14 Jan 2023 11:43:33 +0000
Message-ID: <126674.rc1070254396@nixpkgs.nixlore.dev>
In-Reply-To: <126674.rc923885502@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.rc923885502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r1070254396
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,877 @@
> [...]
> +much smaller closure size.
> +
> +`markBroken drv`
> +: Sets the `broken` flag to `true` for `drv`.
> +
> +`unmarkBroken drv`
> +: Set the `broken` flag to `false` for `drv`.
> +

343c9132a138a9931ff2a8e0d02e38acccd542eb
