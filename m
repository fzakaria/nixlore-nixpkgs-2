From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minichlink: init at version bbe0e83
Date: Sun, 16 Jul 2023 18:01:08 +0000
Message-ID: <243828.rc1264722362@nixpkgs.nixlore.dev>
In-Reply-To: <243828.patch.6c6c961dd4e2@nixpkgs.nixlore.dev>
References: <243828@nixpkgs.nixlore.dev> <243828.patch.6c6c961dd4e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243828#discussion_r1264722362
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10090,6 +10090,13 @@
>      githubId = 1651325;
>      name = "maralorn";
>    };
> +  marble = {

It's more common to add yourself as a maintainer in one commit, then provide package changes (or new packages) in the next commit
