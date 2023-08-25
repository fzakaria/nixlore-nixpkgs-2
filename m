From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Fri, 25 Aug 2023 20:39:16 +0000
Message-ID: <250344.rc1306130600@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1306094473@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1306094473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1306130600
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,63 @@
> [...]
> +### How to become a maintainer
> +
> +We encourage people who care about a package to assign themselves as a
> +maintainer. Commit access to the Nixpkgs repository is not required for that.
> +
> +In order to do so, add yourself to the
> +[`maintainer-list.nix`](./maintainer-list.nix), and then to the desired
> +package's `meta.maintainers` list, and send a PR with the changes.

There was another PR by @matthiasbeyer adding that IIRC
EDIT: found it, it was  #248013 you actually commented on it already :eyes:
