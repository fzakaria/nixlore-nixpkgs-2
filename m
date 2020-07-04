From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chore: make pr templ more beginnger friendly
Date: Sat, 04 Jul 2020 06:13:56 +0000
Message-ID: <92244.rc449744294@nixpkgs.nixlore.dev>
In-Reply-To: <92244.patch.5bf98ba74afb@nixpkgs.nixlore.dev>
References: <92244@nixpkgs.nixlore.dev> <92244.patch.5bf98ba74afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92244#discussion_r449744294
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -13,15 +13,18 @@ Reviewing guidelines: https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/do
> 
>  ###### Things done
> 
> -
> +<!--
> +Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.
> +You might find this discussion useful: https://discourse.nixos.org/t/making-the-pull-request-template-more-beginner-friendly-nixpkgs/388

We should point to documentation in this repository rather than discourse discussions.
There is .github/CONTRIBUTING.md if you want to add something. Discussions are harder to consume than a concise description of what these points mean.
