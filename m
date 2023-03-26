From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] create OCaml team and add to team-list
Date: Sun, 26 Mar 2023 23:32:18 +0000
Message-ID: <223314.rc1148673164@nixpkgs.nixlore.dev>
In-Reply-To: <223314.patch.f051ea371f7e@nixpkgs.nixlore.dev>
References: <223314@nixpkgs.nixlore.dev> <223314.patch.f051ea371f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223314#discussion_r1148673164
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -568,6 +568,14 @@ with lib.maintainers; {
> [...]
> +  ocaml = {
> +    members = [
> +      alizter
> +    ];
> +    scope = "Maintain the OCaml ecosystem.";
> +    shortName = "OCaml";
> +  };
> +

```suggestion
```
