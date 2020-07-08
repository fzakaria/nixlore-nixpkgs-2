From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] chore: modernize PR template
Date: Wed, 08 Jul 2020 00:11:37 +0000
Message-ID: <92612.rc451211504@nixpkgs.nixlore.dev>
In-Reply-To: <92612.rc451192710@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev> <92612.rc451192710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612#discussion_r451211504
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -13,16 +17,30 @@ Reviewing guidelines: https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/do
> 
>  ###### Things done
> 
> -
> +
> +
> +- [ ] Tested sucessful build of final PR `GITHUB_TOKEN=<YOUR_TOKEN> nixpkgs-review pr <pr-number>`.

https://github.com/Mic92/nixpkgs-review/issues/115
