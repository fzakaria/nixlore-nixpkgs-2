From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts.{blacklistExtensions, seekTo}: Init at unstable-2022-10-02
Date: Fri, 03 Mar 2023 14:33:20 +0000
Message-ID: <219349.rc1124538327@nixpkgs.nixlore.dev>
In-Reply-To: <219349@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349#discussion_r1124538327
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10692,6 +10692,15 @@
>      githubId = 8214542;
>      name = "Nicolò Balzarotti";
>    };
> +  nicoo = {
> +    email = "nicoo@debian.org";
> +    gihub = "nbraud";

```suggestion
    github = "nbraud";
```
