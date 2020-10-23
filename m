From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 23 Oct 2020 05:32:30 +0000
Message-ID: <100660.rc510615293@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r515356714@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r515356714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510615293
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,360 @@
> [...]
> +
> +You find this demo project at https://github.com/fzakaria/nixos-maven-example
> +
> +## Solving for dependencies
> +
> +### buildMaven with NixOS/mvn2nix-maven-plugin
> +
> +> ⚠️ Although _buildMaven_ is the "blessed" way within nixpkgs, as of 2020, it hasn't seen much activity in quite a while.

e.g:

```suggestion
> ⚠️ Although `buildMaven` is the "blessed" way within nixpkgs, as of 2020, it hasn't seen much activity in quite a while.
```
