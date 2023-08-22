From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Tue, 22 Aug 2023 13:21:02 +0000
Message-ID: <250344.rc1301639930@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1301625751@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1301625751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1301639930
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,49 @@
> [...]
> +
> +Maintainers that have become inactive on a given package can be removed. This
> +helps us keep an accurate view of what parts of nixpkgs are well maintained or
> +not.
> +
> +The inactivity measure is currently not strictly enforced. We would typically
> +look at it if we notice that the author hasn't reacted to package-related
> +notifications for more than 3 months.

Well, this is a non-pressing change to a package one is a maintainer of, and I guess «wait a week or a bit more for maintainer reaction» should be treated as «maintainer in question» in this case…
