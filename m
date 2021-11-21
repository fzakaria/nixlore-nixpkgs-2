From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nux: init at 0.1.4
Date: Sun, 21 Nov 2021 09:18:21 +0000
Message-ID: <146820.rc753770876@nixpkgs.nixlore.dev>
In-Reply-To: <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
References: <146820@nixpkgs.nixlore.dev> <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146820#discussion_r753770876
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2617,6 +2617,12 @@
>      githubId = 841969;
>      name = "David Kuo";
>    };
> +  drzoidberg = {
> +    email = "jakob@mast3rsoft.com";
> +    github = "jakobneufeld";
> +    githubId = "24791219"

```suggestion
    githubId = "24791219";
```

fixes CI error
