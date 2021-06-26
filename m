From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hy: 0.19.0 -> 1.0a1 and improvements
Date: Sat, 26 Jun 2021 17:05:09 +0000
Message-ID: <128123.rc659193127@nixpkgs.nixlore.dev>
In-Reply-To: <128123.patch.30a15dbc5e6c@nixpkgs.nixlore.dev>
References: <128123@nixpkgs.nixlore.dev> <128123.patch.30a15dbc5e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128123#discussion_r659193127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/hy.section.md b/doc/languages-frameworks/hy.section.md
> @@ -0,0 +1,37 @@
> [...]
> +
> +### Installation with packages {#installation-with-packages}
> +
> +Creating `hy` derivation with custom `python` packages is really simple and similar to the way that python does it. Attribute `hy` provides function `withPackages` that creates custom `hy` derivation with specified packages.
> +
> +For example if you want to create shell with `matplotlib` and `numpy`, you can do it like so:
> +
> +```shell

```suggestion
```ShellSession
```
