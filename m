From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Wed, 23 Aug 2023 14:34:00 +0000
Message-ID: <250344.rc1303117218@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1299443711@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1299443711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1303117218
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,49 @@
> [...]
> +
> +## Definition and role of the maintainer
> +
> +The main responsibility of a maintainer is to keep the packages they maintain
> +in a functioning state, and keep up with updates. In order to do that, they
> +are empowered to make decisions over the packages they maintain.
> +
> +By default, we expect committers to wait at least a week before merging

Can you look at c67b737cd4d81303dc9cdaeb6f7b6f4be42a2ae7 and tell me if that is good enough? I'm keeping the text short so people are more likely to read it. And therefor try to not overload with exceptions.
