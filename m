From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Wed, 23 Aug 2023 20:26:51 +0000
Message-ID: <250344.rc1303507374@nixpkgs.nixlore.dev>
In-Reply-To: <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1303507374
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,64 @@
> [...]
> +
> +In order to do so, add yourself to the
> +[`maintainer-list.nix`](./maintainer-list.nix), and then to the desired
> +package's `meta.maintainers` list, and send a PR with the changes.
> +
> +### How to lose maintainer status
> +
> +Maintainers that have become inactive on a given package can be removed. This

```suggestion
Maintainers who have become inactive on a given package can be removed. This
```
