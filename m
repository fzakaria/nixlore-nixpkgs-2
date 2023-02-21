From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.plugin-git: init at 0.1
Date: Tue, 21 Feb 2023 17:21:48 +0000
Message-ID: <217425.rc1113365430@nixpkgs.nixlore.dev>
In-Reply-To: <217425.patch.0ce06fe5480e@nixpkgs.nixlore.dev>
References: <217425@nixpkgs.nixlore.dev> <217425.patch.0ce06fe5480e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217425#discussion_r1113365430
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15294,6 +15294,11 @@
>      github = "unrooted";
>      githubId = 30440603;
>    };
> +  unsolvedcypher = {

Please split this out into its own commit with the message `maintainers: add unsolvedcypher`
