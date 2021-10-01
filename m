From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/maintainers-list: add Matrix IDs
Date: Fri, 01 Oct 2021 20:30:02 +0000
Message-ID: <140136.rc720523379@nixpkgs.nixlore.dev>
In-Reply-To: <140136.patch.f887d5b363b7@nixpkgs.nixlore.dev>
References: <140136@nixpkgs.nixlore.dev> <140136.patch.f887d5b363b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140136#discussion_r720523379
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8637,6 +8770,7 @@
>    piegames = {
>      name = "piegames";
>      email = "nix@piegames.de";
> +    matrix = "@piegamesde:matrix.org";

```suggestion
    matrix = "@piegames:matrix.org";
```

I'd be interested in knowning how you got that handle. There are some `piegamesde` Matrix accounts out there, but not on matrix.org.
