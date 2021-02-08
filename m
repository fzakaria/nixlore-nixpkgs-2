From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mat2: Init at 0.12.0
Date: Mon, 08 Feb 2021 19:31:39 +0000
Message-ID: <112413.rc572313178@nixpkgs.nixlore.dev>
In-Reply-To: <112413.patch.bcbe48355fff@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev> <112413.patch.bcbe48355fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413#discussion_r572313178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6649,6 +6649,21 @@
> [...]
> +    email = "nicoo@debian.org";
> +
> +    github = "nicoo";
> +    githubId = 1155801;
> +    keys = [{
> +      longkeyid = "rsa4096/0xEC9D370872BC7A8C";
> +      fingerprint = "E44E 9EA5 4B8E 256A FB73  49D3 EC9D 3708 72BC 7A8C";
> +    }, {

```suggestion
    }
    {
```
