From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Mon, 28 Feb 2022 02:00:51 +0000
Message-ID: <162121.rc815535200@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.e46d0c5f523d@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.e46d0c5f523d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r815535200
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13989,4 +13989,10 @@
>      github = "nigelgbanks";
>      githubId = 487373;
>    };
> +  ghostbuster91 = {

This file _should_ be in alphabetical order https://github.com/NixOS/nixpkgs/blob/5de4e87560c3ceefa7e87ba481761ea9e1a35496/maintainers/maintainer-list.nix#L49.

(just move your entry. Dont move those which are already out of order)
