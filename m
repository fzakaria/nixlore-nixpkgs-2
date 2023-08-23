From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Wed, 23 Aug 2023 20:25:54 +0000
Message-ID: <250344.rc1303506585@nixpkgs.nixlore.dev>
In-Reply-To: <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1303506585
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,64 @@
> [...]
> +
> +In case of conflict, the maintainer takes priority and is allowed to revert
> +the changes. This can happen for example if the maintainer was on holiday.
> +
> +### How to become a maintainer
> +
> +We encourage people who care about a package to assign themselves as a
> +maintainer. You don't require to have nixpkgs commit access to do so.

```suggestion
maintainer. Commit access to the Nixpkgs repository is not required for that.
```
