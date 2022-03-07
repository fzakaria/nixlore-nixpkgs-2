From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Request PRs describe themselves
Date: Mon, 07 Mar 2022 18:09:38 +0000
Message-ID: <162790.rc820971553@nixpkgs.nixlore.dev>
In-Reply-To: <162790.rc820952748@nixpkgs.nixlore.dev>
References: <162790@nixpkgs.nixlore.dev> <162790.rc820952748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162790#discussion_r820971553
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -8,8 +8,12 @@ List of open PRs: https://github.com/NixOS/nixpkgs/pulls
>  Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-contributions
>  -->
>  
> -###### Motivation for this change
> +###### Description of this change

> Don't the commit messages already describe the change?

Yes, but many PRs have multiple commits and therefore a description that summarizes them all is nice to have. Also, most people automatically state why they are doing things when asked about describing, provided that they have a motivation worth stating.
