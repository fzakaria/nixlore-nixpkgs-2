From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chore: add typed pr templates
Date: Thu, 09 Jul 2020 02:44:54 +0000
Message-ID: <92676.rc451932391@nixpkgs.nixlore.dev>
In-Reply-To: <92676.rc451846546@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev> <92676.rc451846546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676#discussion_r451932391
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE/module_update.md b/.github/PULL_REQUEST_TEMPLATE/module_update.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +- [ ] changes are backward compatible
> +- [ ] removed options are declared with `mkRemovedOptionModule`
> +- [ ] changes that are not backward compatible are documented in release notes
> +- [ ] module tests succeed on ARCHITECTURE
> +- [ ] options types are appropriate
> +- [ ] options description is set
> +- [ ] options example is provided

example for "options"
not example of "option"
This is correct.
