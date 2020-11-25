From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phd2: init at 2.6.9dev1
Date: Wed, 25 Nov 2020 02:12:08 +0000
Message-ID: <102200.rc530062579@nixpkgs.nixlore.dev>
In-Reply-To: <102200.r538105621@nixpkgs.nixlore.dev>
References: <102200@nixpkgs.nixlore.dev> <102200.r538105621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102200#discussion_r530062579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3487,6 +3487,12 @@
> [...]
>      name = "Tom Hinton";
>    };
> +  hjones2199 = {
> +    email = "hjones2199@gmail.com";
> +    github = "hjones2199";
> +    githubId = 5525217;
> +    name = "Hunter Jones";
> +  };

Please put this into a separate commit with the message ``maintainers: add hjones2199``.
