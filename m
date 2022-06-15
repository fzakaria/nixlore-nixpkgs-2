From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sokol: init at unstable-2022-06-13
Date: Wed, 15 Jun 2022 00:36:36 +0000
Message-ID: <177670.rc897425725@nixpkgs.nixlore.dev>
In-Reply-To: <177670.patch.beb073b41fb3@nixpkgs.nixlore.dev>
References: <177670@nixpkgs.nixlore.dev> <177670.patch.beb073b41fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177670#discussion_r897425725
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6303,12 +6303,6 @@
>      githubId = 1843676;
>      name = "Jonathan Reeve";
>    };
> -  jonnybolton = {

Split this commit into two.

If you need some tutorial, read this SO post:

https://stackoverflow.com/questions/6217156/break-a-previous-commit-into-multiple-commits
