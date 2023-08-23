From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Wed, 23 Aug 2023 10:05:55 +0000
Message-ID: <250344.rc1302792109@nixpkgs.nixlore.dev>
In-Reply-To: <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1302792109
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,51 @@
> [...]
> +## Definition and role of the maintainer
> +
> +The main responsibility of a maintainer is to keep the packages they maintain
> +in a functioning state, and keep up with updates. In order to do that, they
> +are empowered to make decisions over the packages they maintain.
> +
> +By default, we expect committers to wait at least a week before merging
> +changes on packages they are not maintaining. This should leave enough time

Strictly speaking, this does not make an exception for a non-committer-maintainer approved changes. Maybe it would be better writing to say it?
