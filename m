From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add davidarmstronglewis to maintainer-list.nix
Date: Thu, 11 Nov 2021 04:08:23 +0000
Message-ID: <145441.rc747187116@nixpkgs.nixlore.dev>
In-Reply-To: <145441.patch.b1df71e8e277@nixpkgs.nixlore.dev>
References: <145441@nixpkgs.nixlore.dev> <145441.patch.b1df71e8e277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145441#discussion_r747187116
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2595,6 +2595,12 @@
>      githubId = 91113;
>      name = "David Kleuker";
>    };
> +  davidarmstronglewis = {
> +    email = "davidlewis@mac.com";
> +    github = "davidarmstronglewis";
> +    githubId = 6754950;

```
$ curl -Ssq https://api.github.com/users/davidarmstronglewis | jq -r .id
6754950
```
