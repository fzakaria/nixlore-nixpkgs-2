From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 03:09:27 +0000
Message-ID: <245243.rc1292931295@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.37968083e7e8@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.37968083e7e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1292931295
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/development.md b/doc/development.md
> @@ -0,0 +1,10 @@
> +# Development of Nixpkgs {#part-development}

This is a new manual section intended to contain development information relevant to _users_, such as:

- How to report bugs or request a change (using the issue tracker)
- How to test pull requests (without reviewing the code)
- How to check if merged pull requests are available in releases

But the section isn't there yet, for now it just contains a starting blurb and then some moved documentation from before.
