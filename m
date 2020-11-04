From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 04:33:39 +0000
Message-ID: <102675.rc517092289@nixpkgs.nixlore.dev>
In-Reply-To: <102675.patch.de21c941977e@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.patch.de21c941977e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517092289
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2827,6 +2827,12 @@
> [...]
>      }];
>    };
> +  fabianhjr = {
> +    email = "fabianhjr@protonmail.com";
> +    github = "fabianhjr";
> +    githubId = 303897;
> +    name = "Fabián Heredia Montiel";
> +  };

commit message should be:
```
maintainers: add fabianhjr
```
