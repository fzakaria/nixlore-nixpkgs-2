From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CODEOWNERS: Add OCaml maintainers
Date: Wed, 15 Mar 2023 18:21:24 +0000
Message-ID: <221307.rc1137571853@nixpkgs.nixlore.dev>
In-Reply-To: <221307@nixpkgs.nixlore.dev>
References: <221307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221307#discussion_r1137571853
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -568,6 +568,18 @@ with lib.maintainers; {
>      shortName = "Numtide team";
>    };
>  
> +  ocaml = {
> +    githubTeams = [
> +      "ocaml"
> +    ];

```suggestion
    ];
```
