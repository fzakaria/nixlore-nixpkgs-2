From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Sun, 07 Aug 2022 05:43:36 +0000
Message-ID: <185503.rc939610680@nixpkgs.nixlore.dev>
In-Reply-To: <185503.patch.1a90e4391d84@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.patch.1a90e4391d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r939610680
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10298,6 +10298,14 @@
>      githubId = 178496;
>      name = "Philipp Middendorf";
>    };
> +  pmw = {
> +    email = "philip@mailworks.org";
> +    matrix = "@philip4g:matrix.org";
> +    name = "Philip White";

```suggestion
    name = "Philip White";
    github = "philipmw";
    githubId = 1379645;
```
