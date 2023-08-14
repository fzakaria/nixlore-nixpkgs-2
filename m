From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:24:37 +0000
Message-ID: <245243.rc1293700680@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293085752@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293085752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293700680
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -1,77 +1,193 @@
> -# How to contribute
> +# Contributing to Nixpkgs
> +
> +This document is for people wanting to contribute to the implementation of Nixpkgs.
> +This involves interacting with implementation changes that are proposed using [GitHub](https://github.com/) [pull requests](https://docs.github.com/pull-requests) to the [Nixpkgs](https://github.com/nixos/nixpkgs/) repository (which you're in right now).
> +
> +As such, a GitHub account is required, which you can sign up for [here](https://github.com/signup).

Good point, the Discourse link is mentioned in the [package-specific quick start guide](https://nixos.org/manual/nixpkgs/stable/#chap-quick-start), which was moved to `pkgs/README.md` in this PR. But that should definitely be lifted into the `CONTRIBUTING.md` document, I added it in 8fe2d9f34e2e3bea6366873be4905267d42378ad!
