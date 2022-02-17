From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fava: 1.19 -> 1.21
Date: Thu, 17 Feb 2022 12:23:30 +0000
Message-ID: <160021.rc808991962@nixpkgs.nixlore.dev>
In-Reply-To: <160021.patch.0a86745f45c6@nixpkgs.nixlore.dev>
References: <160021@nixpkgs.nixlore.dev> <160021.patch.0a86745f45c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160021#discussion_r808991962
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13894,4 +13894,10 @@
>      github = "nigelgbanks";
>      githubId = 487373;
>    };
> +  tusj = {

additions to maintainer list should be a separate commit
(ordered before the commit that introduces the use of the entry)
