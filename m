From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: init at 0.2.0
Date: Fri, 22 Jan 2021 08:50:21 +0000
Message-ID: <109917.rc562476277@nixpkgs.nixlore.dev>
In-Reply-To: <109917.patch.d2466067c19b@nixpkgs.nixlore.dev>
References: <109917@nixpkgs.nixlore.dev> <109917.patch.d2466067c19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109917#discussion_r562476277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3455,6 +3455,11 @@
>        fingerprint = "7FC7 98AB 390E 1646 ED4D  8F1F 797F 6238 68CD 00C2";
>      }];
>    };
> +  greizgh = {
> +    email = "greizgh@ephax.org";
> +    github = "greizgh";
> +    githubId = 1313624;

```suggestion
    githubId = 1313624;
    name = "greizgh";
```
