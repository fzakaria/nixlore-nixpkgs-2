From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-sddm: init unstable-2022-12-03
Date: Mon, 03 Jul 2023 13:58:41 +0000
Message-ID: <240990.rc1250934026@nixpkgs.nixlore.dev>
In-Reply-To: <240990.patch.b751f852a7dd@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev> <240990.patch.b751f852a7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990#discussion_r1250934026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3127,6 +3127,17 @@
> [...]
>    };
> +  cobalt = {
> +    name = "Cobalt";
> +
> +    email = "cobalt@cobalt.rocks";
> +    github = "Chaostheorie";
> +    githubId = 42151227;
> +

```suggestion
    email = "cobalt@cobalt.rocks";
    github = "Chaostheorie";
    githubId = 42151227;
```
