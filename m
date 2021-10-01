From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/maintainers-list: add Matrix IDs
Date: Fri, 01 Oct 2021 20:52:28 +0000
Message-ID: <140136.rc720534389@nixpkgs.nixlore.dev>
In-Reply-To: <140136.patch.f887d5b363b7@nixpkgs.nixlore.dev>
References: <140136@nixpkgs.nixlore.dev> <140136.patch.f887d5b363b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140136#discussion_r720534389
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19,7 +20,8 @@
>  
>      - `handle` is the handle you are going to use in nixpkgs expressions,
>      - `name` is your, preferably real, name,
> -    - `email` is your maintainer email address, and
> +    - `email` is your maintainer email address,
> +    - `matrix` is your Matrix user ID,

```suggestion
    - `matrix` is your Matrix user ID, and
```
