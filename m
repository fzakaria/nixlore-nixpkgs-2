From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Sun, 10 Sep 2023 11:58:08 +0000
Message-ID: <254328.rc1320756431@nixpkgs.nixlore.dev>
In-Reply-To: <254328.patch.b9a1f44937ed@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev> <254328.patch.b9a1f44937ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#discussion_r1320756431
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18444,6 +18444,16 @@
> [...]
>    };
> +  wigust = {
> +    name = "Oleg Pykhalov";
> +    email = "go.wigust@gmail.com";
> +    github = "wigust";
> +    githubId = 7709598;
> +    keys = [{
> +      # primary: "C955 CC5D C048 7FB1 7966  40A9 199A F6A3 67E9 4ABB"

You know you can list multiple keys?
