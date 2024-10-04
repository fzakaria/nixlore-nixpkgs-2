From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Fri, 04 Oct 2024 14:47:22 +0000
Message-ID: <238757.rc1787834836@nixpkgs.nixlore.dev>
In-Reply-To: <238757.rc1787825481@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.rc1787825481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1787834836
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14746,6 +14746,14 @@
>      githubId = 818502;
>      name = "Nathan Yong";
>    };
> +  natsukagami = {

Determined. You've already added yourself as a maintainer via some other commit. Please rebase your current branch and pick which of the two maintainer attrs you'd prefer (this one seems to have more info).
