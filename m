From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/maintainers-list: add Matrix IDs
Date: Fri, 01 Oct 2021 14:46:57 +0000
Message-ID: <140136.rc720311465@nixpkgs.nixlore.dev>
In-Reply-To: <140136.patch.f887d5b363b7@nixpkgs.nixlore.dev>
References: <140136@nixpkgs.nixlore.dev> <140136.patch.f887d5b363b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140136#discussion_r720311465
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1108,6 +1122,7 @@
>    };
>    artturin = {
>      email = "artturin@artturin.com";
> +    matrix = "artturin:matrix.org";

```suggestion
    matrix = "@artturin:matrix.org";
```
