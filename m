From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] selectdefaultapplication: init at unstable-2021-08-12
Date: Mon, 25 Jul 2022 01:21:09 +0000
Message-ID: <174354.rc928346010@nixpkgs.nixlore.dev>
In-Reply-To: <174354.rc927675013@nixpkgs.nixlore.dev>
References: <174354@nixpkgs.nixlore.dev> <174354.rc927675013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174354#discussion_r928346010
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14720,4 +14720,10 @@
> [...]
>      githubId = 8409320;
>    };
> +  nsnelson = {
> +    email = "noah.snelson@protonmail.com";
> +    name = "Noah Snelson";
> +    github = "peeley";
> +    githubId = 30942198;
> +  };

Whoops, my bad! For some reason, I thought you meant alphabetizing the fields of the `nsnelson` map 😅. Should be fixed now.
