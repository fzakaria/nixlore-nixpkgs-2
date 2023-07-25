From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localproxy: init at 3.1.0
Date: Tue, 25 Jul 2023 15:15:04 +0000
Message-ID: <245073.rc1273709632@nixpkgs.nixlore.dev>
In-Reply-To: <245073.patch.647560fa692c@nixpkgs.nixlore.dev>
References: <245073@nixpkgs.nixlore.dev> <245073.patch.647560fa692c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245073#discussion_r1273709632
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15560,6 +15560,10 @@
>      githubId = 7669898;
>      name = "Katharina Fey";
>    };
> +  spalf = {
> +    email = "tom@tombarrett.xyz";
> +    name = "tom barrett";

How about adding the `github` and `githubId` attributes ?
