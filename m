From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cgal: init at unstable-20220516
Date: Sat, 21 May 2022 18:34:58 +0000
Message-ID: <173278.rc878747216@nixpkgs.nixlore.dev>
In-Reply-To: <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
References: <173278@nixpkgs.nixlore.dev> <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173278#discussion_r878747216
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5749,6 +5749,10 @@
>      githubId = 938744;
>      name = "John Chadwick";
>    };
> +  jcomcl = {
> +    name = "J. CoMcL";
> +    email = "jordan.conwaymcl@gmail.com";

`github` and `githubId` are missing
