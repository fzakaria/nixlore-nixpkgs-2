From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Wed, 07 Dec 2022 21:22:31 +0000
Message-ID: <200977.rc1042694749@nixpkgs.nixlore.dev>
In-Reply-To: <200977.patch.e065a546dde6@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.patch.e065a546dde6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1042694749
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1671,6 +1671,15 @@
>        fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02";
>      }];
>    };
> +  benjaminedwardwebb = {

Split this patch in a separate commit.

(There is no need of a new PR, just a new commit in this same PR. Look at https://stackoverflow.com/questions/6217156/break-a-previous-commit-into-multiple-commits for a tutorial.)
