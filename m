From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.05] bun: init at 0.1.1
Date: Sun, 10 Jul 2022 05:15:42 +0000
Message-ID: <180900.rc917341046@nixpkgs.nixlore.dev>
In-Reply-To: <180900.rc917340845@nixpkgs.nixlore.dev>
References: <180900@nixpkgs.nixlore.dev> <180900.rc917340845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180900#discussion_r917341046
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2742,6 +2742,15 @@
> [...]
>    };
> +  DAlperin = {
> +    email = "git@dov.dev";
> +    github = "DAlperin";
> +    githubId = 16063713;
> +    name = "Dov Alperin";
> +    keys = [{
> +      fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61";

@bobby285271 here it is. Could you throw this in for me? I don't have a commit bit on nixpkgs so I can't actually modify this pr.
