From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttf-tw-moe: first version
Date: Wed, 07 Oct 2020 13:51:37 +0000
Message-ID: <99955.rc501029502@nixpkgs.nixlore.dev>
In-Reply-To: <99955.rc501024101@nixpkgs.nixlore.dev>
References: <99955@nixpkgs.nixlore.dev> <99955.rc501024101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99955#discussion_r501029502
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3951,6 +3951,12 @@
>      githubId = 2502736;
>      name = "James Hillyerd";
>    };
> +  jiehong = {
> +    email = "nixos@majiehong.com";
> +    github = "Jiehong";
> +    githubId = 42 ?;

You can retrieve it via API from https://api.github.com/users/Jiehong (as mentioned at the top of the file).
