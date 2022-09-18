From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init phetch
Date: Sun, 18 Sep 2022 16:36:02 +0000
Message-ID: <191715.rc973746269@nixpkgs.nixlore.dev>
In-Reply-To: <191715.patch.be57fca54a5b@nixpkgs.nixlore.dev>
References: <191715@nixpkgs.nixlore.dev> <191715.patch.be57fca54a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191715#discussion_r973746269
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4365,6 +4365,13 @@
> [...]
>      name = "Andreas Fehn";
>    };
> +  felixalbrigtsen = {
> +    email = "felixalbrigtsen@gmail.com";
> +    github = "felixalbrigtsen";
> +    githubId = 64613093;
> +    name = "Felix Albrigtsen";
> +    matrix = "felixalb:pvv.ntnu.no";

```suggestion
    matrix = "@felixalb:pvv.ntnu.no";
```
