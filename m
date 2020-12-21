From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Mon, 21 Dec 2020 18:09:14 +0000
Message-ID: <107077.rc546853391@nixpkgs.nixlore.dev>
In-Reply-To: <107077.rc546377709@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.rc546377709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r546853391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5222,6 +5222,10 @@
>      githubId = 10626;
>      name = "Andreas Wagner";
>    };
> +  lrworth = {
> +    email = "luke@worth.id.au";
> +    name = "Luke Worth";

It wouldn't be the first time I would need to dig up some maintainer and adding this infos just makes this less painful and it is not like I could not find these **public** information anyway.

> don't think digging that information up is a very nice thing to do.

I literally copied his username from **this** PR and did one api request to github which just gives publicly  accessible information. This is the equivalent to looking in the index and glosar of a book to find some information.

I don't see any reason for the fuzz.
