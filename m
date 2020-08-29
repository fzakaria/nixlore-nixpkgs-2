From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustscan: init at 1.8.0
Date: Sat, 29 Aug 2020 06:11:02 +0000
Message-ID: <96576.rc479613855@nixpkgs.nixlore.dev>
In-Reply-To: <96576.patch.0fcebc338d0d@nixpkgs.nixlore.dev>
References: <96576@nixpkgs.nixlore.dev> <96576.patch.0fcebc338d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96576#discussion_r479613855
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7995,6 +7995,12 @@
> [...]
>      name = "Сухарик";
>    };
> +  SuperSandro2000 = {
> +    email = "sandro.jaeckel@gmail.com";
> +    github = "SuperSandro2000";
> +    githubId = 7258858;
> +    name = "Sandro Jäckel";
> +  };

Do this is in a separate commit with the message

```
maintainers: add SuperSandro2000
```
